unsafe extern "C" {
    fn hypot(x: f64, y: f64) -> f64;
}

fn main() {
    let (a, b) = unsafe { (hypot(3.0, 4.0), hypot(5.0, 12.0)) };
    println!("{a:.1} {b:.1}");
}
