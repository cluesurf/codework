struct Point {
    x: i32,
    y: i32,
}

impl Point {
    fn sum(&self) -> i32 {
        self.x + self.y
    }
}

#[kani::proof]
fn verify_auto_dereference() {
    let boxed = Box::new(Point { x: 3, y: 4 });
    let boxed_reference = &boxed;
    let second = Box::new(Point { x: 10, y: -2 });
    assert_eq!(boxed_reference.sum(), 7);
    assert_eq!(second.sum(), 8);
}
