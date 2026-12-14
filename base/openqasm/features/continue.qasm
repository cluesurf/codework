OPENQASM 3.0;

array[int[32], 5] items = {3, -1, 4, -2, 5};
int[32] positiveSum = 0;

for int[32] item in items {
  if (item < 0) {
    continue;
  }
  positiveSum += item;
}
