int count_digits(int n) {
  int digits = 0;
  do {
    n /= 10;
    digits += 1;
  } while (n > 0);
  return digits;
}
