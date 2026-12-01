#pragma once
#include <cuda_runtime.h>

// c = a + b on row-major matrices with h rows and w columns (element = row * w + col).
// `block` is the thread-block shape; the grid is yours to compute.
void launch_add_x_col(int w, int h, const float* a, const float* b, float* c, dim3 block);
void launch_add_x_row(int w, int h, const float* a, const float* b, float* c, dim3 block);
