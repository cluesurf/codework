let positiveRatio = (numerator: num, denominator: num): num => {
  assert(denominator > 0);
  return numerator / denominator;
};

assert(positiveRatio(12, 3) == 4);
