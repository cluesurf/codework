// Check with Stan's built-in static linter: stanc --warn-pedantic official-static-linter.stan
functions {
  int check_flag(int flag) {
    int unused_value = 5;
    if (flag == 1) {
      return 1;
    }
    return 0;
  }
}

transformed data {
  int active = check_flag(1);
}
