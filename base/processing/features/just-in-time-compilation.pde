long sumStep(int n) {
  long total = 0;
  for (int i = 1; i <= n; i++) {
    total += i;
  }
  return total;
}

void setup() {
  long result = 0;
  for (int run = 0; run < 200; run++) {
    result = sumStep(100000);
  }
  println(result);
  exit();
}
