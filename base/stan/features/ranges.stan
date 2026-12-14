functions {
  int sum_even_range(int start_value, int end_value, int step) {
    int count = (end_value - start_value) %/% step + 1;
    array[count] int progression = linspaced_int_array(count, start_value, end_value);
    return sum(progression);
  }
}

generated quantities {
  int even_sum = sum_even_range(2, 10, 2); // 30
}
