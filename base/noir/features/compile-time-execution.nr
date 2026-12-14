comptime fn factorial(n: u32) -> u32 {
    let mut result: u32 = 1;
    for i in 2..(n + 1) {
        result *= i;
    }
    result
}

global FACT_6: u32 = comptime { factorial(6) };

#[test]
fn test_compile_time_execution() {
    assert_eq(FACT_6, 720);
}
