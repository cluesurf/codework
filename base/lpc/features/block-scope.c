int *check_block_scope() {
  int total = 10;
  int inner_total;
  {
    int total = 25;
    inner_total = total;
  }
  return ({ inner_total, total });
}
