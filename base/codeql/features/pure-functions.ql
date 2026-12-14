// CodeQL predicates are statically pure with zero I/O or global mutation.
bindingset[a, b]
int squareSum(int a, int b) {
  result = a * a + b * b
}

select squareSum(3, 4)
