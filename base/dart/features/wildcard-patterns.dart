B middle<A, B, C>((A, B, C) triple) => switch (triple) {
      (_, final value, _) => value,
    };

void main() {
  print(middle((1, 42, 9)));
  print(middle(('a', 'b', 'c')));
}
