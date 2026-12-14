int *borrow_and_mutate() {
  int *values = ({ 10, 20, 30 });
  int *slice = values[0..2];
  int sum = 0;
  foreach (int v in slice) {
    sum += v;
  }
  values += ({ 40 });
  return ({ sum, sizeof(values) });
}
