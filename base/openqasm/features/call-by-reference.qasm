OPENQASM 3.0;

def swapValues(mutable array[int[32], 1] left, mutable array[int[32], 1] right) {
  int[32] saved = left[0];
  left[0] = right[0];
  right[0] = saved;
}

array[int[32], 1] alpha = {10};
array[int[32], 1] beta = {25};
swapValues(alpha, beta);
