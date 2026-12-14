// Gleam generalizes unannotated module-level functions polymorphically.
fn identity(value) {
  value
}

pub fn pair_identity() -> #(Int, String) {
  #(identity(42), identity("ok"))
}
