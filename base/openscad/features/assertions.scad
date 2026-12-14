// Built-in assert guards division before computing the ratio
function positive_ratio(numerator, denominator) =
  assert(denominator > 0, "denominator must be positive")
  numerator / denominator;

echo(positive_ratio(15, 3)); // ECHO: 5
// positive_ratio(15, 0);    // aborts evaluation with assertion failure
