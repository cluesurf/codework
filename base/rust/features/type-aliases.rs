type Point2D = (f64, f64);

fn manhattan(p: Point2D) -> f64 {
    p.0.abs() + p.1.abs()
}

fn main() {
    let coords = (3.0, 4.0);
    println!("{}", manhattan(coords));
}
