// Test + benchmark harness for 03-matrix-add. You don't need to edit this file.
//
// Usage: ./matadd [--block BXxBY] [--tests-only] [--profile col|row]

#include <algorithm>
#include <cmath>
#include <cstdarg>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#include <vector>

#include <cuda_runtime.h>
#include "kernel.cuh"

static constexpr double PEAK_BW_GBS = 360.0;  // RTX 3060 spec (progress.md)
static constexpr int    WARMUP_RUNS = 3;
static constexpr int    TIMED_RUNS  = 20;
static constexpr int    BENCH_W     = 16392;  // not a multiple of 16; rows start on a 32 B sector
static constexpr int    BENCH_H     = 8197;
static constexpr float  SENTINEL    = -12345.0f;

using LaunchFn = void (*)(int, int, const float*, const float*, float*, dim3);
struct Variant { const char* name; LaunchFn fn; };
static const Variant VARIANTS[2] = {{"add_x_col", launch_add_x_col}, {"add_x_row", launch_add_x_row}};

static FILE* g_log = nullptr;

// Print to stdout and test_output.txt.
static void out(const char* fmt, ...) {
    va_list args;
    va_start(args, fmt);
    vprintf(fmt, args);
    va_end(args);
    fflush(stdout);
    if (g_log) {
        va_start(args, fmt);
        vfprintf(g_log, fmt, args);
        va_end(args);
        fflush(g_log);
    }
}

#define CUDA_CHECK(call)                                                      \
    do {                                                                      \
        cudaError_t err_ = (call);                                            \
        if (err_ != cudaSuccess) {                                            \
            out("CUDA error: %s\n  at %s:%d\n  in  %s\n",                     \
                cudaGetErrorString(err_), __FILE__, __LINE__, #call);         \
            if (g_log) fclose(g_log);                                         \
            std::exit(EXIT_FAILURE);                                          \
        }                                                                     \
    } while (0)

static void cpu_add(size_t n, const float* a, const float* b, float* c) {
    for (size_t i = 0; i < n; ++i) c[i] = a[i] + b[i];
}

static bool verify(const std::vector<float>& ref, const std::vector<float>& got, int w) {
    size_t bad = 0;
    for (size_t i = 0; i < ref.size(); ++i) {
        // One IEEE add: CPU and GPU must match exactly (NaN also fails)
        if (!(ref[i] == got[i])) {
            if (bad < 5)
                out("    mismatch at row=%zu col=%zu: expected %.7g, got %.7g%s\n", i / w, i % w, ref[i],
                    got[i], got[i] == SENTINEL ? "  (never written)" : "");
            ++bad;
        }
    }
    if (bad) out("    %zu / %zu elements wrong\n", bad, ref.size());
    return bad == 0;
}

struct Data {
    int w, h;
    size_t n, bytes;
    std::vector<float> a, b, ref, got;
    float *d_a = nullptr, *d_b = nullptr, *d_c = nullptr;

    Data(int w_, int h_) : w(w_), h(h_), n(size_t(w_) * h_), bytes(n * sizeof(float)), a(n), b(n), ref(n), got(n) {
        std::mt19937 rng(42);
        std::uniform_real_distribution<float> dist(-1.0f, 1.0f);
        for (size_t i = 0; i < n; ++i) { a[i] = dist(rng); b[i] = dist(rng); }
        cpu_add(n, a.data(), b.data(), ref.data());
        CUDA_CHECK(cudaMalloc(&d_a, bytes));
        CUDA_CHECK(cudaMalloc(&d_b, bytes));
        CUDA_CHECK(cudaMalloc(&d_c, bytes));
        CUDA_CHECK(cudaMemcpy(d_a, a.data(), bytes, cudaMemcpyHostToDevice));
        CUDA_CHECK(cudaMemcpy(d_b, b.data(), bytes, cudaMemcpyHostToDevice));
    }
    ~Data() {
        CUDA_CHECK(cudaFree(d_a));
        CUDA_CHECK(cudaFree(d_b));
        CUDA_CHECK(cudaFree(d_c));
    }
};

static bool test(Data& d, const Variant& v, dim3 block) {
    std::fill(d.got.begin(), d.got.end(), SENTINEL);
    CUDA_CHECK(cudaMemcpy(d.d_c, d.got.data(), d.bytes, cudaMemcpyHostToDevice));
    v.fn(d.w, d.h, d.d_a, d.d_b, d.d_c, block);
    CUDA_CHECK(cudaGetLastError());       // launch-configuration errors
    CUDA_CHECK(cudaDeviceSynchronize());  // errors during execution
    CUDA_CHECK(cudaMemcpy(d.got.data(), d.d_c, d.bytes, cudaMemcpyDeviceToHost));
    bool ok = verify(d.ref, d.got, d.w);
    out("  %s  %5d rows x %5d cols  %s\n", v.name, d.h, d.w, ok ? "PASS" : "FAIL");
    return ok;
}

static void bench(Data& d, const Variant& v, dim3 block) {
    cudaEvent_t start, stop;
    CUDA_CHECK(cudaEventCreate(&start));
    CUDA_CHECK(cudaEventCreate(&stop));
    std::vector<float> times;
    for (int r = 0; r < WARMUP_RUNS + TIMED_RUNS; ++r) {
        CUDA_CHECK(cudaEventRecord(start));
        v.fn(d.w, d.h, d.d_a, d.d_b, d.d_c, block);
        CUDA_CHECK(cudaGetLastError());
        CUDA_CHECK(cudaEventRecord(stop));
        CUDA_CHECK(cudaEventSynchronize(stop));
        float ms = 0.0f;
        CUDA_CHECK(cudaEventElapsedTime(&ms, start, stop));
        if (r >= WARMUP_RUNS) times.push_back(ms);
    }
    std::sort(times.begin(), times.end());
    float med = times[times.size() / 2];
    double moved = 3.0 * double(d.bytes);  // useful bytes: read a, read b, write c
    double gbs = moved / (med * 1e-3) / 1e9;
    out("  %s  block %ux%u  median %8.3f ms (min %.3f, max %.3f)  %6.1f GB/s useful = %5.1f%% of %.0f\n",
        v.name, block.x, block.y, med, times.front(), times.back(), gbs, 100.0 * gbs / PEAK_BW_GBS, PEAK_BW_GBS);
    CUDA_CHECK(cudaEventDestroy(start));
    CUDA_CHECK(cudaEventDestroy(stop));
}

int main(int argc, char** argv) {
    unsigned bx = 16, by = 16;
    bool tests_only = false;
    int profile = -1;
    for (int i = 1; i < argc; ++i) {
        bool has_next = i + 1 < argc;
        if (!std::strcmp(argv[i], "--tests-only")) tests_only = true;
        else if (!std::strcmp(argv[i], "--block") && has_next && sscanf(argv[i + 1], "%ux%u", &bx, &by) == 2) ++i;
        else if (!std::strcmp(argv[i], "--profile") && has_next && !std::strcmp(argv[i + 1], "col")) { profile = 0; ++i; }
        else if (!std::strcmp(argv[i], "--profile") && has_next && !std::strcmp(argv[i + 1], "row")) { profile = 1; ++i; }
        else { fprintf(stderr, "usage: %s [--block BXxBY] [--tests-only] [--profile col|row]\n", argv[0]); return EXIT_FAILURE; }
    }
    if (bx == 0 || by == 0) { fprintf(stderr, "block dimensions must be positive\n"); return EXIT_FAILURE; }
    dim3 block(bx, by);

    g_log = fopen("test_output.txt", "w");
    cudaDeviceProp prop;
    CUDA_CHECK(cudaGetDeviceProperties(&prop, 0));
    out("Device: %s (sm_%d%d, %d SMs)   block %ux%u\n", prop.name, prop.major, prop.minor, prop.multiProcessorCount, bx, by);

    bool ok = true;
    if (profile >= 0) {
        out("Profile mode: single launch\n");
        Data d(BENCH_W, BENCH_H);
        ok = test(d, VARIANTS[profile], block);
    } else {
        out("\nEdge-case sizes:\n");
        const int sizes[][2] = {{1, 1}, {1, 1000}, {1000, 1}, {16, 16}, {37, 53}, {53, 37}, {257, 1023}};  // w, h
        for (auto& s : sizes) {
            Data d(s[0], s[1]);
            for (auto& v : VARIANTS) ok &= test(d, v, block);
        }
        if (ok && !tests_only) {
            out("\nBenchmark (%d rows x %d cols):\n", BENCH_H, BENCH_W);
            Data d(BENCH_W, BENCH_H);
            for (auto& v : VARIANTS) ok &= test(d, v, block);
            if (ok) for (auto& v : VARIANTS) bench(d, v, block);
        }
    }
    out("\n%s\n", ok ? "ALL TESTS PASSED" : "TESTS FAILED");
    if (g_log) fclose(g_log);
    return ok ? EXIT_SUCCESS : EXIT_FAILURE;
}
