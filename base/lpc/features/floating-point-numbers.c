float circle_area(float radius) {
  return 3.141592653589793 * radius * radius;
}

mixed *inspect_floats() {
  float area = circle_area(2.5);
  string inf_err = catch(1.0 / 0.0);
  string nan_err = catch(0.0 / 0.0);
  return ({ area, inf_err != 0, nan_err != 0 });
}
