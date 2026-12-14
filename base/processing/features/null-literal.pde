String displayName(String nickname) {
  if (nickname == null) {
    return "guest";
  }
  return nickname;
}

void setup() {
  String nickname = null;
  println(displayName(nickname));
  exit();
}
