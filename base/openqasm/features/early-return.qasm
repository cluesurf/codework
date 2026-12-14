OPENQASM 3.0;

def firstEven(readonly array[int[32], 5] nums) -> int[32] {
  for int[32] value in nums {
    if ((value % 2) == 0) {
      return value;
    }
  }
  return -1;
}

array[int[32], 5] data = {3, 7, 8, 10, 12};
int[32] found = firstEven(data);
