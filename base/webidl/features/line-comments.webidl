// Doubles the supplied signed 32-bit integer value
[Exposed=(Window, Worker)]
interface MathHelpers {
  long doubleValue(long n); // returns 2 * n
};
