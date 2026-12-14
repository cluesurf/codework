const limit = 10;

fn takeInt32(x: i32) -> i32 {
    return x;
}

fn takeFloat32(y: f32) -> f32 {
    return y;
}

fn testCoercion() -> f32 {
    return f32(takeInt32(limit)) + takeFloat32(limit);
}
