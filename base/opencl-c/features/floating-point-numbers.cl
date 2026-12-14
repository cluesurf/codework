#pragma OPENCL EXTENSION cl_khr_fp64 : enable

static double circle_area(double radius) {
    return 3.141592653589793 * radius * radius;
}

__kernel void floating_point_demo(__global double *out, __global int *flags) {
    if (get_global_id(0) == 0) {
        double zero = 0.0;
        double inf_val = 1.0 / zero;
        double nan_val = zero / zero;
        out[0] = circle_area(2.5);
        flags[0] = isinf(inf_val) ? 1 : 0;
        flags[1] = isnan(nan_val) ? 1 : 0;
    }
}
