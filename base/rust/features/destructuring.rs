struct Point {
    x: i32,
    y: i32,
}

fn main() {
    let Point { x, y } = Point { x: 3, y: 4 };
    let (name, score) = ("Ada", 42);
    println!("{name}: ({x}, {y}) -> {score}");
}
