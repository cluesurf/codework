int sumSlice(int[] values, int start, int end) {
  int total = 0;
  for (int i = start; i < end; i++) {
    total += values[i];
  }
  return total;
}

void setup() {
  IntList owned = new IntList(10, 20, 30);
  int total = sumSlice(owned.array(), 0, 3);
  owned.append(40);
  println(total + " " + owned.size());
  exit();
}
