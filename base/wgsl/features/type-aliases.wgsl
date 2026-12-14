alias Point2D = vec2<f32>;

fn manhattan(p: Point2D) -> f32 {
    return abs(p.x) + abs(p.y);
}

fn evaluatePoint() -> f32 {
    let raw: vec2<f32> = vec2<f32>(3.0, 4.0);
    return manhattan(raw);
}
