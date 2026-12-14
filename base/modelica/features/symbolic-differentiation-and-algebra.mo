model SymbolicDerivative
  Real x(start = 0.0);
  Real polynomial;
  Real exactDerivative;
equation
  der(x) = 1.0;
  polynomial = x^3 + 2 * x^2 - 5 * x + 1;
  // Compiler differentiates symbolically to 3 * x^2 + 4 * x - 5
  exactDerivative = der(polynomial);
end SymbolicDerivative;
