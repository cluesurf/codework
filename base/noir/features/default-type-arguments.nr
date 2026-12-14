// Noir resolves default specializations via type aliases and constructor inference.
struct Container<T> {
    value: T,
}

type DefaultContainer = Container<str<5>>;

#[test]
fn test_default_type_arguments() {
    let text_box: DefaultContainer = Container { value: "ready" };
    let number_box: Container<i32> = Container { value: 42 };

    assert_eq(text_box.value, "ready");
    assert_eq(number_box.value, 42);
}
