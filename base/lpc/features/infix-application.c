// Binary divisibility predicate applied via LPC's infix -> dispatch
private int factor;

void create(int a) {
  factor = a;
}

int divides(int b) {
  return (b % factor) == 0;
}

int check_divides() {
  return new("/lib/divisor", 3)->divides(12);
}
