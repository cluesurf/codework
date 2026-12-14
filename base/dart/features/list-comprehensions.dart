List<int> evenSquares(int start, int end) {
  return [
    for (var number = start; number <= end; number++)
      if (number.isEven) number * number,
  ];
}

void main() {
  print(evenSquares(1, 10));
}
