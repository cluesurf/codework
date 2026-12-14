// Traits declare required (abstract) methods alongside concrete provided methods
// and cannot be instantiated directly without a concrete implementing type.
trait Shape {
    fn area(&self) -> f64;

    fn summary(&self) -> String {
        format!("area={:.1}", self.area())
    }
}

struct Rectangle {
    width: f64,
    height: f64,
}

impl Shape for Rectangle {
    fn area(&self) -> f64 {
        self.width * self.height
    }
}

#[kani::proof]
fn verify_abstract_methods() {
    let rectangle = Rectangle { width: 4.0, height: 5.0 };
    assert_eq!(rectangle.summary(), "area=20.0");
}
