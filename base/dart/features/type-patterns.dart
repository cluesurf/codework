int describeAny(Object? value) => switch (value) {
      int number => number * 2,
      String text => text.length,
      _ => 0,
    };

void main() {
  print(describeAny(21));
  print(describeAny('hello'));
  print(describeAny(true));
}
