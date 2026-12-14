model ExponentiationDemo
  // Modelica requires parentheses for chained powers and binds ^ tighter than unary -
  constant Real tower = 2 ^ (3 ^ 2); // 512.0
  constant Real negatedPower = -2 ^ 2; // -(2 ^ 2) = -4.0
  constant Real squaredNeg = (-2) ^ 2; // 4.0
end ExponentiationDemo;
