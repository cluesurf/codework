int sumNamedAndPositional() {
  const point = (x: 3, y: 4);
  const mixed = (x: 3, 4);
  assert(point.x == 3 && point.y == 4);
  assert(mixed.x == 3 && mixed.$1 == 4);
  return point.x + mixed.$1;
}

void main() {
  print(sumNamedAndPositional());
}
