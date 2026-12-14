// Standard Power Fx formulas and UDFs are statically pure by default
squareSum(a: Number, b: Number): Number =
    a * a + b * b;

result = squareSum(3, 4); // 25

// Calling behavioral functions such as Set(), Notify(), or Trace() inside
// squareSum is rejected statically as a behavior function in a pure formula
