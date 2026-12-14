enable f16;

fn typedLiterals() -> f32 {
    let small = 255u;
    let wide = 1000i;
    let ratio = 0.5f;
    let halfRatio = 0.5h;
    return f32(small) + f32(wide) + ratio + f32(halfRatio);
}
