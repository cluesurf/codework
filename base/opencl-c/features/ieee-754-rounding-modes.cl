#pragma OPENCL EXTENSION cl_khr_fp64 : enable

__kernel void rounding_modes_demo(__global float *out, __global int *strictly_greater) {
    if (get_global_id(0) == 0) {
        double third = 1.0 / 3.0;
        float upward = convert_float_rtp(third);
        float downward = convert_float_rtn(third);
        out[0] = downward;
        out[1] = upward;
        strictly_greater[0] = (upward > downward) ? 1 : 0;
    }
}
