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
    let boxed_ref = &boxed;
    println!("{} {}", boxed_ref.sum(), Box::new(Point { x: 10, y: -2 }).sum());
}
