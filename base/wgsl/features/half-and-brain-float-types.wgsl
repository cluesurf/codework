enable f16;

fn halfPrecisionMath() -> vec2<f16> {
    let a: f16 = 1.5h;
    let b: f16 = 2.25h;
    let sum: f16 = a + b;
    let quantized: f16 = f16(1000.5f);
    return vec2<f16>(sum, quantized);
}
