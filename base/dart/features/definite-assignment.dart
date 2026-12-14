String classifyScore(int score) {
  final String status;
  if (score >= 50) {
    status = 'high';
  } else {
    status = 'low';
  }
  // Omitting the else branch causes a compile-time definite-assignment error.
  return status;
}

void main() {
  print(classifyScore(72));
  print(classifyScore(30));
}
