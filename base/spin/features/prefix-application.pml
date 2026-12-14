#define add(x, y) ((x) + (y))
#define mul(x, y) ((x) * (y))

inline computeScaled(a, b, c, out) {
  out = mul(add(a, b), c)
}

init {
  int res;
  computeScaled(3, 4, 5, res);
  assert(res == 35)
}
