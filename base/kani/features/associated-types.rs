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

#[kani::proof]
fn verify_associated_types() {
    let boxed = IntBox(42);
    assert_eq!(boxed.get(), 42);
}
