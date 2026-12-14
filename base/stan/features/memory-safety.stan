transformed data {
  // Stan compiles to RAII C++ (Eigen and arena autodiff) with no garbage collector.
  vector[3] values = [2.0, 4.0, 6.0]';
  real slice_sum = sum(segment(values, 1, 3)); // 12.0
  vector[4] extended = append_row(values, 8.0);
  int extended_length = num_elements(extended); // 4
}
