#pragma OPENCL EXTENSION cl_khr_fp16 : enable

__kernel void half_float_demo(__global float *out, __global ulong *out_size) {
    if (get_global_id(0) == 0) {
        half a = (half)1.5f;
        half b = (half)2.25f;
        half sum = a + b;
        half quantized = (half)1000.5f;
        out[0] = (float)sum;
        out[1] = (float)quantized;
        out_size[0] = (ulong)sizeof(half);
    }
}
