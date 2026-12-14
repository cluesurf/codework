comptime fn double_result(target: FunctionDefinition) -> Quoted {
    let body = target.body();
    quote {
        fn add_doubled(a: i32, b: i32) -> i32 {
            let sum = $body;
            sum * 2
        }
    }
}

#[double_result]
fn add(a: i32, b: i32) -> i32 {
    a + b
}

#[test]
fn test_attribute_macros() {
    assert_eq(add_doubled(3, 4), 14);
    assert_eq(add_doubled(5, 0), 10);
}
