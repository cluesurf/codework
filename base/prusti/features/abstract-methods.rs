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

// `Shape` cannot be instantiated directly because `area` is abstract.
fn main() {
    let rect = Rectangle { width: 4.0, height: 5.0 };
    assert_eq!(rect.summary(), "area=20.0");
}
