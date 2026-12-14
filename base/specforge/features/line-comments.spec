// Specification for doubling an integer input
spec "double-value" {
  version "0.1.0"
}

behavior double_value "Multiply an integer by two" {
  status   verified // active verified behavior
  contract "double_value(n) returns 2 * n"

  verify unit "double_value(21) returns 42" // check exact product
}
