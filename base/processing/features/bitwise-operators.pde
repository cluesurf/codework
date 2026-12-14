void setup() {
  int maskA = 0b1100;
  int maskB = 0b1010;
  int andResult = maskA & maskB;
  int orResult = maskA | maskB;
  int xorResult = maskA ^ maskB;
  int notResult = (~maskA) & 0b1111;
  println(andResult + " " + orResult + " " + xorResult + " " + notResult);
  exit();
}
