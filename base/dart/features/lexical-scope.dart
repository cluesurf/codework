const int base = 10;

int addBase(int x) => x + base;

int invokeWithShadow() {
  const int base = 100;
  return addBase(5) + (base * 0);
}

void main() {
  print(invokeWithShadow());
}
