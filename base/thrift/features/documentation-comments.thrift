/**
 * Doubles an integer value.
 *
 * @param n Input integer to multiply by two.
 * @return The value 2 * n.
 */
service MathService {
  i64 doubleValue(1: required i64 n),
}
