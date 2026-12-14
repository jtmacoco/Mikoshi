#include "kernel.cuh"

// Kernel A: the global x index selects the COLUMN, the global y index selects the ROW.
__global__ void add_x_col(int w, int h, const float* a, const float* b, float* c) {
    int row = blockIdx.y * blockDim.y + threadIdx.y;
    int col = blockIdx.x * blockDim.x + threadIdx.x;
    if (row < h && col < w) {
        int index = (row * w) + col;
        c[index] = a[index] + b[index];
    }
}

// Kernel B: the global x index selects the ROW, the global y index selects the COLUMN.
__global__ void add_x_row(int w, int h, const float* a, const float* b, float* c) {
    int row = blockIdx.x * blockDim.x + threadIdx.x;
    int col = blockIdx.y * blockDim.y + threadIdx.y;
    if (row < h && col < w) {
        int index = (row * w) + col;
        c[index] = a[index] + b[index];
    }

}

void launch_add_x_col(int w, int h, const float* a, const float* b, float* c, dim3 block) {
    dim3 grid((w + block.x - 1)/block.x, (h+block.y-1)/block.y);  // TODO: how many blocks in x, how many in y?
    add_x_col<<<grid, block>>>(w, h, a, b, c);
    // (main.cu checks cudaGetLastError() and syncs right after this call.)
}

void launch_add_x_row(int w, int h, const float* a, const float* b, float* c, dim3 block) {
    dim3 grid((h + block.x - 1)/block.x, (w+block.y-1)/block.y);  // TODO: how many blocks in x, how many in y?
    add_x_row<<<grid, block>>>(w, h, a, b, c);
}
