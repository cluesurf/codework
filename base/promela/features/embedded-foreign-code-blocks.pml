int a = 19;
int b = 23;
int sum = 0;

inline addFast(x, y, out) {
  a = x;
  b = y;
  c_code {
    now.sum = now.a + now.b;
  };
  out = sum;
}

init {
  int total;
  addFast(19, 23, total);
  assert(total == 42);
}
