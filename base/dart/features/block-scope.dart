(int, int) blockScopeDemo() {
  const total = 10;
  final int innerTotal;
  {
    const total = 25;
    innerTotal = total;
  }
  return (innerTotal, total);
}

void main() {
  print(blockScopeDemo());
}
