@fragment
fn computeGradient(@location(0) uv: vec2<f32>) -> @location(0) vec4<f32> {
    let dx = dpdx(uv.x);
    let dy = dpdy(uv.y);
    let grad = vec2<f32>(abs(dx), abs(dy));
    return vec4<f32>(grad, 0.0, 1.0);
}
