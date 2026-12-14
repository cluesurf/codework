spec "sum-pair" {
  version "0.1.0"
}

behavior sum_pair "Compute (a + 1) + (b + 1) without statement semicolons" {
  status   verified
  contract "left = a + 1; right = b + 1; returns left + right"

  verify unit "sum_pair(3, 4) returns 9"
}
