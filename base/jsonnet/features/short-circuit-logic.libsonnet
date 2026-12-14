local safeDivides(divisor, dividend) =
  divisor != 0 && (dividend % divisor == 0);

{
  safeZero: safeDivides(0, 10),                       // false (skips % 0)
  safeExact: safeDivides(5, 10),                      // true
  shortOr: true || error 'right operand not forced',  // true
}
