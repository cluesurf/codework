#define ADD(x, y) ((x) + (y))
#define MUL(x, y) ((x) * (y))

inline computeScaled(a, b, c, out) {
  out = MUL(ADD(a, b), c);
}

init {
  int scaled;
  computeScaled(3, 4, 5, scaled);
  assert(scaled == 35);
}
