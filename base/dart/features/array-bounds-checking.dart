int readAt(List<int> numbers, int index) {
  return numbers[index];
}

void main() {
  const numbers = [10, 20, 30];
  print(readAt(numbers, 2));
  try {
    print(readAt(numbers, 5));
  } on RangeError catch (error) {
    print('bounds error: $error');
  }
}
