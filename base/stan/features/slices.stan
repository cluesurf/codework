transformed data {
  vector[5] items = [10.0, 20.0, 30.0, 40.0, 50.0]';
  // Stan 1-based range slicing and segment() select [20, 30, 40].
  vector[3] middle = items[2:4];
  real range_sum = sum(middle);                // 90.0
  real segment_sum = sum(segment(items, 2, 3)); // 90.0
}
