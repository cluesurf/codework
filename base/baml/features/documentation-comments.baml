/// Doubles an integer value and returns the scaled result.
///
/// @param n Input integer to double.
/// @returns Twice the input value.
pub function double(n: int) -> int {
  n * 2
}

function main() -> void {
  log.info(double(6));
}
