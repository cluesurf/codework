// Noir boolean `&` and `|` evaluate both sides for circuits; inside
// `unconstrained fn`, `if` branches short-circuit and skip the right operand.
unconstrained fn safe_divides(divisor: i32, dividend: i32) -> bool {
    if divisor != 0 { (dividend % divisor) == 0 } else { false }
}

#[test]
unconstrained fn test_short_circuit_logic() {
    let mut probe_count: u32 = 0;
    let probe_side_effect = || -> bool {
        probe_count += 1;
        true
    };

    assert(!safe_divides(0, 10));
    assert(safe_divides(5, 10));
    let skipped = if true { true } else { probe_side_effect() };
    assert(skipped);
    assert_eq(probe_count, 0);
}
