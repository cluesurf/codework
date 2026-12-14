BigInt factorial(int limit) {
  var product = BigInt.one;
  for (var step = 2; step <= limit; step++) {
    product *= BigInt.from(step);
  }
  return product;
}

void main() {
  print(BigInt.two.pow(100));
  print(factorial(30));
}
