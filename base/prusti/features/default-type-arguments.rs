struct Container<T = String> {
    value: T,
}

fn main() {
    let default_item: Container = Container {
        value: String::from("ready"),
    };
    let integer_item: Container<i32> = Container { value: 42 };
    assert_eq!(default_item.value, "ready");
    assert_eq!(integer_item.value, 42);
}
