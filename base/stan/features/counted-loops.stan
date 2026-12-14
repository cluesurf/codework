functions {
  int sum_squares(int low, int high) {
    int total = 0;
    for (i in low:high) {
      total += i * i;
    }
    return total;
  }
}

generated quantities {
  int sum_to_five = sum_squares(1, 5);  // 55
  int sum_to_three = sum_squares(1, 3); // 14
}
