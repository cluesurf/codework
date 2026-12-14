fn main {
  let is_ready : Bool = true
  let has_error : Bool = false
  let can_proceed = is_ready && !has_error
  let failed = !is_ready || has_error
  let check = false || 3 > 5
  // `if 1 { println("yes") }` is rejected at compile time; conditions require Bool.
  println("\{can_proceed} \{failed} \{check}")
}
