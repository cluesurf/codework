// Build shared library: cyna build --shared math.cy -o libmath.so
export c("multiply_values") fn multiply_values(a: i32, b: i32): i32 {
    return a * b;
}

fn verify(): i32 {
    return if multiply_values(6, 7) == 42 { 0 } else { 1 };
}
