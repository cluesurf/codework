functions {
  real clamp(real value, real low, real high) {
    if (value < low) {
      return low;
    } else if (value > high) {
      return high;
    } else {
      return value;
    }
  }
}

generated quantities {
  real upper_clamped = clamp(15.0, 0.0, 10.0); // 10.0
  real lower_clamped = clamp(-3.0, 0.0, 10.0); // 0.0
  real middle_value = clamp(7.0, 0.0, 10.0);   // 7.0
}
