float circle_area(float radius) {
    return 3.141592653589793 * radius * radius;
}

int main() {
    float area = circle_area(2.5);
    float infinity = Math.inf;
    float not_a_number = Math.nan;
    int(0..1) nan_not_equal = not_a_number != not_a_number;
    mixed zero_divide = catch { float unused = 1.0 / 0.0; };
    write("area=%.15f inf=%O isnan=%d neq=%d div0=%d\n",
          area, infinity, Float.isnan(not_a_number), nan_not_equal, zero_divide != 0);
    return 0;
}
