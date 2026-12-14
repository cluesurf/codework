fn swizzleDemo() -> vec4<f32> {
    var color = vec4<f32>(1.0, 0.5, 0.25, 1.0);
    let swapped: vec3<f32> = color.bgr;
    color = vec4<f32>(0.0, 1.0, color.zw);
    return vec4<f32>(color.xy, swapped.x, color.w);
}
