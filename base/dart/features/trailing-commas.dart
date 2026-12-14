const colors = [
  'red',
  'green',
  'blue',
];

String joinTwo(
  String first,
  String second,
) {
  return '$first-$second';
}

void main() {
  print(colors.length);
  print(joinTwo(
    'red',
    'blue',
  ));
}
