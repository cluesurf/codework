trait Container {
    type Item;
    fn get(&self) -> Self::Item;
}

struct IntBox(i32);

impl Container for IntBox {
    type Item = i32;

    fn get(&self) -> i32 {
        self.0
    }
}

fn main() {
    assert_eq!(IntBox(42).get(), 42);
}
