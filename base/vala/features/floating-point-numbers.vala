double circle_area (double radius) {
    return 3.141592653589793 * radius * radius;
}

void main () {
    double area = circle_area (2.5);
    double zero = 0.0;
    double positive_infinity = 1.0 / zero;
    double not_a_number = zero / zero;

    assert (positive_infinity.is_infinity () == 1);
    assert (not_a_number.is_nan () && not_a_number != not_a_number);
    print ("area=%.15f inf=%g nan=%s\n", area, positive_infinity, not_a_number.is_nan ().to_string ());
}
