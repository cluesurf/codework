void main() {
  const isReady = true;
  const hasError = false;

  print(isReady && !hasError);
  print(!isReady || hasError);
  print(false || (3 > 5));
  print(isReady is bool);
  // if (1) {} // Compile-time error: int cannot be used where bool is required.
}
