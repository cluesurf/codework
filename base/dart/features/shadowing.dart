int shadowDemo() {
  const value = '42';
  final parsed = int.parse(value);
  {
    final value = parsed;
    final doubled = value * 2;
    {
      final value = doubled;
      return value;
    }
  }
}

void main() {
  print(shadowDemo());
}
