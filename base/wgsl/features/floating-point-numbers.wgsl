fn circleArea(radius: f32) -> f32 {
    return 3.14159265f * radius * radius;
}

fn inspectFloats(zero: f32) -> vec3<f32> {
    let area = circleArea(2.5f);
    let infVal = 1.0f / zero;
    let nanVal = zero / zero;
    return vec3<f32>(area, infVal, nanVal);
}
