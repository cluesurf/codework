String displayName(String? nickname) {
  if (nickname == null) {
    return 'guest';
  }
  return nickname;
}

void main() {
  const String? nickname = null;
  print(displayName(nickname));
  print(displayName('Ada'));
}
