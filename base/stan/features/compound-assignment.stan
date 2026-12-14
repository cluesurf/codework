functions {
  tuple(array[] int, int) bump_slot(array[] int counts, int index) {
    array[size(counts)] int updated = counts;
    int call_counter = 0;
    call_counter += 1;
    updated[index] += 5;
    return (updated, call_counter);
  }
}

generated quantities {
  array[2] int counts = {10, 20};
  // Stan arrays are 1-based, so index 2 selects the second element (20 -> 25).
  tuple(array[2] int, int) outcome = bump_slot(counts, 2);
  array[2] int updated_counts = outcome.1; // {10, 25}
  int evaluations = outcome.2;             // 1
}
