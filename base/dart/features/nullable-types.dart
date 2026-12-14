String? findNick(int id) {
  return id == 1 ? 'ada' : null;
}

int nickLength(int id) {
  final nick = findNick(id);
  if (nick == null) {
    return 0;
  }
  return nick.length;
}

void main() {
  print(nickLength(1));
  print(nickLength(9));
}
