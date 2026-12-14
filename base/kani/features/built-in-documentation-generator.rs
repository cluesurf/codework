// Generate browsable API documentation with `cargo doc --no-deps`.

/// Computes the tax-inclusive price from a base `price` and fractional `rate`.
pub fn add_tax(price: f64, rate: f64) -> f64 {
    price * (1.0 + rate)
}

#[kani::proof]
fn verify_add_tax() {
    let total = add_tax(100.0, 0.08);
    assert!((total - 108.0).abs() < 1e-9);
}
