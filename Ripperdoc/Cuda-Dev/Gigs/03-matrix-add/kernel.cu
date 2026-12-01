#include "kernel.cuh"

// Kernel A: the global x index selects the COLUMN, the global y index selects the ROW.
__global__ void add_x_col(int w, int h, const float* a, const float* b, float* c) {
    // TODO
}

// Kernel B: the global x index selects the ROW, the global y index selects the COLUMN.
__global__ void add_x_row(int w, int h, const float* a, const float* b, float* c) {
    // TODO
}

void launch_add_x_col(int w, int h, const float* a, const float* b, float* c, dim3 block) {
    dim3 grid(0, 0);  // TODO: how many blocks in x, how many in y?
    add_x_col<<<grid, block>>>(w, h, a, b, c);
    // (main.cu checks cudaGetLastError() and syncs right after this call.)
}

void launch_add_x_row(int w, int h, const float* a, const float* b, float* c, dim3 block) {
    dim3 grid(0, 0);  // TODO: is it the same grid as above?
    add_x_row<<<grid, block>>>(w, h, a, b, c);
}
