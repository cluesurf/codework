// Generate browsable API reference HTML: cargo doc --no-deps

/// Computes the price after applying a fractional tax rate.
///
/// # Parameters
/// - `price`: Base price before tax.
/// - `rate`: Tax rate expressed as a decimal fraction (for example `0.08`).
pub fn add_tax(price: f64, rate: f64) -> f64 {
    price * (1.0 + rate)
}

fn main() {
    assert!((add_tax(100.0, 0.08) - 108.0).abs() < 1e-9);
}
