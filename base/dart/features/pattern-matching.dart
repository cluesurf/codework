String classifyScore(int score) => switch (score) {
      100 => 'perfect',
      >= 80 && <= 99 => 'strong',
      >= 60 && <= 79 => 'passing',
      _ => 'retry',
    };

void main() {
  for (final score in [100, 88, 65, 42]) {
    print('$score -> ${classifyScore(score)}');
  }
}
