String classify(int temperature) {
  final tier = temperature >= 30
      ? 'hot'
      : temperature >= 15
          ? 'mild'
          : 'cold';
  return tier;
}

void main() {
  print(classify(32));
  print(classify(20));
  print(classify(5));
}
