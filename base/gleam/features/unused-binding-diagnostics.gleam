// Gleam emits a compile-time warning for an unread `let extra = width + height`.
// Prefixing the name with `_` explicitly discards the binding so it compiles cleanly.
pub fn compute_area(width: Int, height: Int) -> Int {
  let _extra = width + height
  width * height
}

pub fn demo() -> Int {
  compute_area(6, 7)
}
