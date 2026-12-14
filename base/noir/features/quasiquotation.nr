comptime fn build_scaled_expr(scale: i32) -> Quoted {
    quote { $scale * x }
}

fn evaluate_scaled(x: i32) -> i32 {
    build_scaled_expr!(3)
}

#[test]
fn test_quasiquotation() {
    assert_eq(evaluate_scaled(5), 15);
}
