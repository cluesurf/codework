String comparePair((int, int) pair) => switch (pair) {
      (final x, final y) when x == y => 'equal',
      (final x, final y) when x > y => 'greater',
      _ => 'less',
    };

void main() {
  print(comparePair((3, 3)));
  print(comparePair((5, 2)));
  print(comparePair((1, 4)));
}
