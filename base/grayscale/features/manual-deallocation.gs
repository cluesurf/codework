fn sumHeapValues() -> i32 {
  let mut buf: *mut i32 = alloc(4 * sizeof(i32)) as *mut i32;
  *(buf + 0) = 5;
  *(buf + 1) = 10;
  *(buf + 2) = 15;
  *(buf + 3) = 20;
  let total: i32 = *(buf + 0) + *(buf + 1) + *(buf + 2) + *(buf + 3);
  free(buf);
  buf = null;
  return total;
}

fn main() -> i32 {
  return sumHeapValues();
}
