struct Point {
    x: i32,
    y: i32,
}

fn manhattan(Point { x, y }: Point) -> i32 {
    x.abs() + y.abs()
}

fn main() {
    println!("{} {}", manhattan(Point { x: -3, y: 4 }), manhattan(Point { x: 0, y: 5 }));
}
