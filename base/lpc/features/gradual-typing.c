mixed load_raw(int flag) {
  return flag ? 21 : "bad";
}

int double_count(int n) {
  return n * 2;
}

int run_boundary(int flag) {
  mixed raw = load_raw(flag);
  if (!intp(raw)) {
    error("Contract error: expected int\n");
  }
  return double_count(raw);
}
