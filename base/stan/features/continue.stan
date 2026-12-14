functions {
  int sum_positive(array[] int items) {
    int total = 0;
    for (i in 1:size(items)) {
      if (items[i] < 0) {
        continue;
      }
      total += items[i];
    }
    return total;
  }
}

generated quantities {
  array[5] int mixed = {3, -1, 4, -2, 5};
  array[2] int negatives = {-5, -1};
  int sum_mixed = sum_positive(mixed);         // 12
  int sum_negatives = sum_positive(negatives); // 0
}
