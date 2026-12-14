void recordSign(int n, List<String> log) {
  if (n > 0) {
    log.add('pos');
  } else if (n == 0) {
    log.add('zero');
  } else {
    log.add('neg');
  }
}

void main() {
  final log = <String>[];
  recordSign(4, log);
  recordSign(0, log);
  recordSign(-9, log);
  print(log);
}
