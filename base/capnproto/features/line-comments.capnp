@0xd3f52f6eb29e52c2;

interface Arithmetic {
  # Doubles the given signed integer and returns the product.
  doubleValue @0 (n :Int64)
    -> (result :Int64); # Returns 2 * n (6 -> 12, -3 -> -6).
}

struct DoubleCase {
  input @0 :Int64;
  expected @1 :Int64; # Expected value after multiplying by 2.
}

const positiveCase :DoubleCase = (input = 6, expected = 12);
const negativeCase :DoubleCase = (input = -3, expected = -6);
