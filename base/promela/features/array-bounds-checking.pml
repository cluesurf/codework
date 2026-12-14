int nums[3];

inline readAt(idx, out) {
  out = nums[idx];
}

init {
  int val;
  nums[0] = 10; nums[1] = 20; nums[2] = 30;
  readAt(2, val);
  assert(val == 30);
  // readAt(5, val) traps in SPIN with an index-out-of-bounds error
}
