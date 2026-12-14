int firstEven(List<int> numbers) {
  for (final number in numbers) {
    if (number.isEven) {
      return number;
    }
  }
  return -1;
}

void main() {
  print(firstEven([1, 3, 8, 10]));
  print(firstEven([1, 3, 5]));
}
