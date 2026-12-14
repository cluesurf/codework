functions {
  real circle_area(real radius) {
    return pi() * radius * radius;
  }
}

transformed data {
  real area = circle_area(2.5);         // 19.634954084936208
  real pos_infinity = 1.0 / 0.0;        // +inf
  real not_a_num = 0.0 / 0.0;           // NaN
  int inf_check = is_inf(pos_infinity); // 1
  int nan_check = is_nan(not_a_num);    // 1
  int nan_equals_self = (not_a_num == not_a_num); // 0
}
