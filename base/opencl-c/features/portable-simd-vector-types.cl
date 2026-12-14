__kernel void simd_add_demo(__global float4 *out) {
    if (get_global_id(0) == 0) {
        float4 left = (float4)(1.0f, 2.0f, 3.0f, 4.0f);
        float4 right = (float4)(5.0f, 6.0f, 7.0f, 8.0f);
        out[0] = left + right;
    }
}
