/*@ requires \is_finite(radius) && 0.0 <= radius <= 1000.0;
  @ assigns \nothing;
  @ ensures \is_finite(\result);
  @*/
double circle_area(double radius) {
  return 3.141592653589793 * radius * radius;
}
/*@ lemma ieee_specials:
  @   \is_infinite((double)(1.0 / 0.0)) && \is_NaN((double)(0.0 / 0.0));
  @*/
