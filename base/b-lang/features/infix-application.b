divides(a, b) {
  return(b % a == 0);
}

main() {
  extrn printf;
  auto direct, called;
  /* Built-in infix modulo and relational operators alongside divides */
  direct = (12 % 3 == 0);
  called = divides(3, 12);
  printf("%d %d*n", direct, called);
}
