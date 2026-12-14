/**
 * Doubles a 32-bit signed integer.
 *
 * @param value - Integer input to multiply by two.
 * @returns Twice the input value.
 */
export function double(value: i32): i32 {
  return value * 2;
}

assert(double(6) == 12);
