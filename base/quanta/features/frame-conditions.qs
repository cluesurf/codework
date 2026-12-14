contract PairPoints {
  state {
    p_x: i64;
    q_x: i64;
  }

  genesis {
    p_x = 1;
    q_x = 4;
  }

  entry set_p_x(v: i64)
    writes(p_x)
  {
    p_x = v;
  }

  entry verify_disjoint()
    reads(p_x, q_x)
    writes(p_x)
  {
    let before_q: i64 = q_x;
    set_p_x(9);
    guard p_x == 9;
    guard q_x == before_q;
  }
}
