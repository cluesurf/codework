__kernel void sobel_2d_stencil(
    const int width,
    const int height,
    __global const float *input_image,
    __global float *output_magnitude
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

    output_magnitude[y * width + x] = sqrt(gradient_x * gradient_x + gradient_y * gradient_y);
}
