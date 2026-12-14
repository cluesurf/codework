static float4 sample_albedo(
    read_only image2d_t albedo_texture,
    sampler_t linear_sampler,
    float2 uv
) {
    return read_imagef(albedo_texture, linear_sampler, uv);
}

__kernel void sample_demo(
    read_only image2d_t albedo_texture,
    __global float4 *out
) {
    const sampler_t linear_sampler =
        CLK_NORMALIZED_COORDS_TRUE | CLK_ADDRESS_CLAMP_TO_EDGE | CLK_FILTER_LINEAR;
    if (get_global_id(0) == 0) {
        out[0] = sample_albedo(albedo_texture, linear_sampler, (float2)(0.5f, 0.5f));
    }
}
