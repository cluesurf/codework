String concat(String first, String second, [String third = '']) {
  return first + second + third;
}

void main() {
  const first = 'Ada';
  const last = 'Lovelace';
  final fullName = first + ' ' + last;
  print(fullName);
  print(concat('v', '2'));
}
