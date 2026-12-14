pure function squareSum
  input Real a;
  input Real b;
  output Real result;
algorithm
  // Pure functions forbid impure calls or global state mutation statically
  result := a * a + b * b;
end squareSum;
