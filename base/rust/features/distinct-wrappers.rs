struct Celsius(f64);
struct Fahrenheit(f64);

fn is_boiling(temp: Celsius) -> bool {
    temp.0 >= 100.0
}

fn main() {
    let _f = Fahrenheit(100.0);
    // is_boiling(_f) and is_boiling(100.0) are compile-time type errors.
    println!("{}", is_boiling(Celsius(100.0)));
}
