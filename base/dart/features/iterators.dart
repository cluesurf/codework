int oddSquareSum(List<int> numbers) {
  return numbers
      .where((value) => value.isOdd)
      .map((value) => value * value)
      .fold(0, (total, squared) => total + squared);
}

void main() {
  print(oddSquareSum([1, 2, 3, 4, 5]));
}
