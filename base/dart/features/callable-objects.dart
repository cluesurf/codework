class LinearScale {
  final int factor;
  final int offset;

  const LinearScale(this.factor, this.offset);

  int call(int input) => factor * input + offset;
}

void main() {
  const scale = LinearScale(3, 2);
  print(scale(5));
  print(scale(0));
}
