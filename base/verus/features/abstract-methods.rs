use vstd::prelude::*;

verus! {

pub trait GridArea {
    spec fn area_spec(&self) -> int;

    fn area_int(&self) -> (area: u64)
        ensures
            area as int == self.area_spec();

    fn is_nonempty(&self) -> (nonempty: bool)
        ensures
            nonempty == (self.area_spec() > 0),
    {
        self.area_int() > 0
    }
}

} // verus!

pub trait Shape {
    fn area(&self) -> f64;

    fn summary(&self) -> String {
        format!("area={:.1}", self.area())
    }
}

pub struct Rectangle {
    pub width: f64,
    pub height: f64,
}

impl Shape for Rectangle {
    fn area(&self) -> f64 {
        self.width * self.height
    }
}

// `Shape` cannot be instantiated directly without a concrete implementing type.
fn main() {
    let rect = Rectangle { width: 4.0, height: 5.0 };
    assert_eq!(rect.summary(), "area=20.0");
}
