int add_one(int x) { return x + 1; }
int square(int x) { return x * x; }

int apply_pipeline() {
  function *ops = ({ (: add_one :), (: square :) });
  int value = 3;
  foreach (function op in ops) {
    value = evaluate(op, value);
  }
  return value;
}
