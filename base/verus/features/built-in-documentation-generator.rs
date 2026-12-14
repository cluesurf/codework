// Generate API reference HTML with: cargo doc --no-deps
use vstd::prelude::*;

verus! {

/// Adds sales tax in basis points to a net price in cents.
///
/// # Parameters
/// - `price_cents`: Base price in integer cents (up to 1_000_000).
/// - `rate_bps`: Tax rate in basis points (for example, `800` for 8%).
///
/// # Returns
/// Total price in cents including rounded-down tax.
pub fn add_tax(price_cents: u64, rate_bps: u64) -> (total: u64)
    requires
        price_cents <= 1_000_000,
        rate_bps <= 10_000,
    ensures
        total == price_cents + (price_cents * rate_bps) / 10_000,
{
    price_cents + (price_cents * rate_bps) / 10_000
}

} // verus!

fn main() {
    assert_eq!(add_tax(10_000, 800), 10_800);
}
