#![allow(mixed_script_confusables)]

fn circle_area(radius: f64) -> f64 {
    let π = 3.14159;
    let δ = radius * radius;
    π * δ
}

fn main() {
    assert!((circle_area(2.0) - 12.56636).abs() < 1e-9);
    assert!((circle_area(1.0) - 3.14159).abs() < 1e-9);
    println!("{:.5} {:.5}", circle_area(2.0), circle_area(1.0));
}
