static void scale_element(__global int *data, int factor) {
    size_t global_id = get_global_id(0);
    data[global_id] *= factor;
}

__kernel void launch_scale(__global int *data, const int factor) {
    if (get_global_id(0) == 0) {
        ndrange_t grid = ndrange_1D(8, 4);
        enqueue_kernel(
            get_default_queue(),
            CLK_ENQUEUE_FLAGS_NO_WAIT,
            grid,
            ^{ scale_element(data, factor); }
        );
    }
}
