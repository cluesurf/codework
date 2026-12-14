OPENQASM 3.0;

def tailPair(readonly array[int[32], 5] items, mutable array[int[32], 2] pair) {
  pair[0] = items[-1];
  pair[1] = items[-2];
}

array[int[32], 5] items = {10, 20, 30, 40, 50};
array[int[32], 2] pair = {0, 0};
tailPair(items, pair);
