module AssertionsDemo

real positiveRatio(real numerator, real denominator) {
    assert denominator > 0.0 : "denominator must be positive";
    return numerator / denominator;
}
