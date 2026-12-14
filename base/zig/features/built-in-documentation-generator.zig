// Generate HTML API reference: zig build-lib -femit-docs tax.zig
/// Adds sales tax at `rate` to `price` and returns the total amount.
pub fn addTax(price: f64, rate: f64) f64 {
    return price * (1.0 + rate);
}
