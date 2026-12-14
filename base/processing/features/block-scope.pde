int total = 10;

int[] inspectScopes() {
  int innerTotal;
  {
    int total = 25;
    innerTotal = total;
  }
  return new int[] { innerTotal, total };
}
