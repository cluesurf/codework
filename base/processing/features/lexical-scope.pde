int base = 10;

int addBase(int x) {
  return x + base;
}

int runCaller() {
  int base = 100;
  return addBase(5);
}
