// Doubles an integer value.
//
// Parameters:
// - `n`: input integer to multiply by two.
//
// Returns `2 * n`.
pub fun double(n : int) : int
  n * 2

pub fun main()
  println(double(6))
