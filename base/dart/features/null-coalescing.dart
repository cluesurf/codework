int resolveTimeout(int? timeoutSeconds) {
  return timeoutSeconds ?? 30;
}

void main() {
  print(resolveTimeout(null));
  print(resolveTimeout(0));
  print(resolveTimeout(10));
}
