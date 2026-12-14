functions {
  real require_positive(real value) {
    if (value <= 0.0) {
      // reject throws a recoverable domain exception caught by the Stan runtime.
      reject("Expected a positive number, got ", value);
    }
    return value;
  }

  real safe_positive(real value) {
    return value > 0.0 ? require_positive(value) : 0.0;
  }
}

generated quantities {
  real valid_value = safe_positive(12.0);    // 12.0
  real fallback_value = safe_positive(-4.0); // 0.0
}
