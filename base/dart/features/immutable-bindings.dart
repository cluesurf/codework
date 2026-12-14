void main() {
  final port = 8080;
  final nextPort = port + 1;
  print(nextPort);
  // port = 9090; // Compile-time error: the final variable 'port' can only be set once.
}
