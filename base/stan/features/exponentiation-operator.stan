transformed data {
  // Stan's ^ operator is right-associative and binds tighter than unary minus.
  real right_assoc = 2 ^ 3 ^ 2; // 2 ^ (3 ^ 2) = 512.0
  real unary_minus = -2 ^ 2;    // -(2 ^ 2) = -4.0
  real three_fourth = 3 ^ 4;    // 81.0
}
