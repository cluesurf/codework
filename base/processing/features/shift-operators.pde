void setup() {
  int leftShift = 3 << 2;
  int arithRight = -16 >> 2;
  int logicalRight = -16 >>> 2;
  println(leftShift + " " + arithRight + " " + logicalRight);
  exit();
}
