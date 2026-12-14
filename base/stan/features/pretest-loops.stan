functions {
  int halvings(int n) {
    int current = n;
    int steps = 0;
    while (current > 1) {
      current = current %/% 2;
      steps += 1;
    }
    return steps;
  }
}

generated quantities {
  int from_sixteen = halvings(16); // 4
  int from_one = halvings(1);      // 0
}
