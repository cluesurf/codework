functions {
  tuple(int, int) block_scope_demo() {
    int total = 10;
    int inner_total = 0;
    {
      int total = 25;
      inner_total = total;
    }
    return (inner_total, total);
  }
}

generated quantities {
  tuple(int, int) result = block_scope_demo(); // (25, 10)
}
