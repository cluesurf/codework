struct Container<T = &'static str> {
    value: T,
}

#[kani::proof]
fn verify_default_type_arguments() {
    let default_container: Container = Container { value: "ready" };
    let integer_container: Container<i32> = Container { value: 42 };

    assert_eq!(default_container.value, "ready");
    assert_eq!(integer_container.value, 42);
}
