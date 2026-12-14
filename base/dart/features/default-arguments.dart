String greet(String name, [String punctuation = '!']) {
  return 'Hello, $name$punctuation';
}

void main() {
  print(greet('Ada'));
  print(greet('Ada', '?'));
}
