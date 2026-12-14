void setup() {
  byte small = 127;
  char port = 65535;
  long counter = 1000000000000L;
  println(small + " (" + Byte.BYTES + "B)");
  println((int) port + " (" + Character.BYTES + "B)");
  println(counter + " (" + Long.BYTES + "B)");
  exit();
}
