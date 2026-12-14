@group(0) @binding(0) var albedoTexture: texture_2d<f32>;
@group(0) @binding(1) var linearSampler: sampler;

@fragment
fn sampleAlbedo(@location(0) uv: vec2<f32>) -> @location(0) vec4<f32> {
    return textureSample(albedoTexture, linearSampler, uv);
}
