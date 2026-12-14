// Build browsable HTML API docs: cargo doc --no-deps --open

/// Computes the total price after applying a percentage tax rate.
///
/// # Arguments
/// * `price` - Base item price before tax.
/// * `rate` - Fractional tax rate (for example `0.08` for 8%).
pub fn add_tax(price: f64, rate: f64) -> f64 {
    price * (1.0 + rate)
}

fn main() {
    println!("{:.2}", add_tax(100.0, 0.08));
}
