__kernel void vector_swizzles_demo(__global float3 *out_swapped, __global float4 *out_color) {
    if (get_global_id(0) == 0) {
        float4 color = (float4)(1.0f, 0.5f, 0.25f, 1.0f);
        float3 swapped = color.zyx;
        color.xy = (float2)(0.0f, 1.0f);
        out_swapped[0] = swapped;
        out_color[0] = color;
    }
}
