@0xa69b3f91b3dd3a43;

interface MathService {
  # Arithmetic RPC operations with schema-attached documentation comments.

  double @0 (n :Int64) -> (result :Int64);
  # Doubles an integer input.
  #
  # Parameters:
  #   n - Signed 64-bit integer to double.
  # Returns:
  #   result - Exact product 2 * n (for example, double(6) -> 12).
}

const sampleInput :Int64 = 6;
const sampleOutput :Int64 = 12;
