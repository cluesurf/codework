OPENQASM 3.0;

array[int[32], 5] elements = {10, 20, 30, 40, 50};
int[32] sliceSum = 0;

// OpenQASM 3.0 slices are inclusive on both bounds: indices 1..3 => {20, 30, 40}
for int[32] value in elements[1:3] {
  sliceSum += value;
}
