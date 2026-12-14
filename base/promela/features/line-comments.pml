// Double the input integer and store the product in result
inline doubleValue(n, result) {
  result = n * 2; // multiply operand by 2
}

init {
  int answer;
  doubleValue(21, answer);
  assert(answer == 42);
}
