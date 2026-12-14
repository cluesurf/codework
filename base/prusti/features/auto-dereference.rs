struct Point {
    x: i32,
    y: i32,
}

impl Point {
    fn sum(&self) -> i32 {
        self.x + self.y
    }
}

fn main() {
    let boxed = Box::new(Point { x: 3, y: 4 });
    let boxed_ref: &Box<Point> = &boxed;
    assert_eq!(boxed_ref.sum(), 7);
    let second = Box::new(Point { x: 10, y: -2 });
    assert_eq!(second.sum(), 8);
}
