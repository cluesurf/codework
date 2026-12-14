// Doubles an integer input and returns the scaled result.
local doubleValue(number) =
  number * 2;  // Multiply the input by 2

# Hash-prefixed line comments are also supported in Jsonnet.
{
  doubleValue:: doubleValue,
  positive: doubleValue(6),    // 12
  negative: doubleValue(-3),   // -6
}
