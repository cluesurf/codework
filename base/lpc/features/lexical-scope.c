private int base = 10;

int add_base(int x) {
  return x + base;
}

int run_caller() {
  int base = 100;
  return add_base(5);
}
