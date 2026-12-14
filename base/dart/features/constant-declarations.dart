const int maxRetries = 3;

int totalAttempts(int extra) => maxRetries + extra;

void main() {
  print(totalAttempts(2));
}
