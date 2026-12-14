module app.verified
exports { @tax_rate }
imports { ./constants::{@base_rate} sha256:"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855" }
digest "8f434346648f6b96"

// Loader checks the normalized SHA-256 digest of ./constants before compiling
fn @tax_rate() -> f64 {
bb0:
  %rate: f64 = call @base_rate { }
  ret %rate
}
