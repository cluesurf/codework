trait Container {
    type Item;
    fn get(self) -> Self::Item;
}

struct IntBox {
    value: i32,
}

impl Container for IntBox {
    type Item = i32;

    fn get(self) -> i32 {
        self.value
    }
}

#[test]
fn test_associated_types() {
    let boxed = IntBox { value: 42 };
    assert_eq(boxed.get(), 42);
}
