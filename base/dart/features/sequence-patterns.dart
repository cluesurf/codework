int endsSum(List<int> items) => switch (items) {
      [final first, ..., final last] => first + last,
      [final only] => only,
      [] => 0,
      _ => 0,
    };

void main() {
  print(endsSum([10, 20, 30, 5]));
  print(endsSum([9]));
  print(endsSum([]));
}
