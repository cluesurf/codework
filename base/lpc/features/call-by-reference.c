void swap_values(int ref left, int ref right) {
  int temp = left;
  left = right;
  right = temp;
}

int *run_swap() {
  int alpha = 10;
  int beta = 25;
  swap_values(ref alpha, ref beta);
  return ({ alpha, beta });
}
