() recordPing() {
  return ();
}

bool verifyUnit() {
  final done = recordPing();
  return done == ();
}

void main() {
  print(verifyUnit());
}
