#pragma once

#include <cmath>

__device__ inline int clamp_coordinate(int value, int limit) {
    if (value < 0) {
        return 0;
    }
    if (value >= limit) {
        return limit - 1;
    }
    return value;
}

__global__ void sobel_2d_stencil_kernel(
    int width,
    int height,
    const float *input_image,
    float *output_magnitude
) {
    int x = blockIdx.x * blockDim.x + threadIdx.x;
    int y = blockIdx.y * blockDim.y + threadIdx.y;
    if (x >= width || y >= height) {
        return;
    }

    int x_left = clamp_coordinate(x - 1, width);
    int x_right = clamp_coordinate(x + 1, width);
    int y_top = clamp_coordinate(y - 1, height);
    int y_bottom = clamp_coordinate(y + 1, height);

    float top_left = input_image[y_top * width + x_left];
    float top_mid = input_image[y_top * width + x];
    float top_right = input_image[y_top * width + x_right];
    float mid_left = input_image[y * width + x_left];
    float mid_right = input_image[y * width + x_right];
    float bottom_left = input_image[y_bottom * width + x_left];
    float bottom_mid = input_image[y_bottom * width + x];
    float bottom_right = input_image[y_bottom * width + x_right];

    float gradient_x =
        -top_left + top_right - 2.0f * mid_left + 2.0f * mid_right - bottom_left + bottom_right;
    float gradient_y =
        -top_left - 2.0f * top_mid - top_right + bottom_left + 2.0f * bottom_mid + bottom_right;

    output_magnitude[y * width + x] = sqrtf(gradient_x * gradient_x + gradient_y * gradient_y);
}
