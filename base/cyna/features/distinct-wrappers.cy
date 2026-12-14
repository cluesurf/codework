type Celsius = distinct f64;
type Fahrenheit = distinct f64;

fn is_boiling(temp: Celsius): bool {
    return (temp as f64) >= 100.0;
}

fn main(): i32 {
    const water: Celsius = Celsius(100.0);
    const warm: Fahrenheit = Fahrenheit(100.0);
    // is_boiling(100.0); // compile error: raw f64 is not Celsius
    // is_boiling(warm);  // compile error: Fahrenheit is distinct from Celsius
    return if is_boiling(water) { 0 } else { 1 };
}
