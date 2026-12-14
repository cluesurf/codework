contract BoxMetrics {
  state {
    box_a: i64;
    box_b: i64;
    box_c: i64;
  }

  fn box_sum() -> i64
    reads(box_a, box_b)
  {
    return box_a + box_b;
  }

  entry verify_read_frame()
    reads(box_a, box_b)
    writes(box_c)
  {
    let before: i64 = box_sum();
    box_c = 999;
    guard box_sum() == before;
  }
}
