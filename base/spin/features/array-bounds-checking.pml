int nums[3];

inline readAt(idx, out) {
  // Spin traps out-of-bounds access such as readAt(5, out) during verification
  out = nums[idx]
}

init {
  int v;
  nums[0] = 10; nums[1] = 20; nums[2] = 30;
  readAt(2, v);
  assert(v == 30)
}
