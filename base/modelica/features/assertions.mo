function positiveRatio
  input Real numerator;
  input Real denominator;
  output Real ratio;
algorithm
  assert(denominator > 0.0, "denominator must be positive");
  ratio := numerator / denominator;
end positiveRatio;
