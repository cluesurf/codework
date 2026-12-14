trait Container<T> {
    type Item;
    fn get(self: @T) -> Self::Item;
}

#[derive(Copy, Drop)]
struct IntBox {
    value: i32,
}

impl IntBoxContainer of Container<IntBox> {
    type Item = i32;
    fn get(self: @IntBox) -> i32 {
        *self.value
    }
}

fn main() {
    let boxed = IntBox { value: 42 };
    assert_eq!(boxed.get(), 42);
}
