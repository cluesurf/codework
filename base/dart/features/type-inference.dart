void main() {
  final numbers = [1, 2, 3];
  final doubled = [for (final n in numbers) n * 2];
  var total = 0;
  for (final value in doubled) {
    total += value;
  }
  print(total);
}
