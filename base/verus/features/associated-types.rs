use vstd::prelude::*;

verus! {

pub trait Container {
    type Item;

    spec fn view_item(&self) -> Self::Item;

    fn get(&self) -> (item: Self::Item)
        ensures
            item == self.view_item();
}

pub struct IntBox(pub i32);

impl Container for IntBox {
    type Item = i32;

    open spec fn view_item(&self) -> i32 {
        self.0
    }

    fn get(&self) -> (item: i32) {
        self.0
    }
}

} // verus!

fn main() {
    assert_eq!(IntBox(42).get(), 42);
}
