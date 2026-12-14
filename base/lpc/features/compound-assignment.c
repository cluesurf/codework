private int call_counter = 0;

int get_index() {
  call_counter += 1;
  return 1;
}

void bump_slot(int *counts, function index_fn) {
  counts[evaluate(index_fn)] += 5;
}
