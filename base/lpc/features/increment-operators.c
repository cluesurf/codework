int *run_increments() {
  int counter = 5;
  int before = counter++;
  int after = ++counter;
  return ({ before, after, counter });
}
