#include "code.cl"

__kernel void verify_sobel_2d_stencil(
    const int width,
    const int height,
    __global const float *input_image,
    __global const float *output_magnitude,
    __global volatile int *error_count
) {
    int x = (int)get_global_id(0);
    int y = (int)get_global_id(1);
    if (x >= width || y >= height) {
        return;
    }

    int x_left = clamp(x - 1, 0, width - 1);
    int x_right = clamp(x + 1, 0, width - 1);
    int y_top = clamp(y - 1, 0, height - 1);
    int y_bottom = clamp(y + 1, 0, height - 1);

    float gx =
        -input_image[y_top * width + x_left] + input_image[y_top * width + x_right]
        - 2.0f * input_image[y * width + x_left] + 2.0f * input_image[y * width + x_right]
        - input_image[y_bottom * width + x_left] + input_image[y_bottom * width + x_right];
    float gy =
        -input_image[y_top * width + x_left] - 2.0f * input_image[y_top * width + x]
        - input_image[y_top * width + x_right] + input_image[y_bottom * width + x_left]
        + 2.0f * input_image[y_bottom * width + x] + input_image[y_bottom * width + x_right];
    float expected = sqrt(gx * gx + gy * gy);

    if (fabs(output_magnitude[y * width + x] - expected) > 1e-4f) {
        atomic_inc(error_count);
    }
}
