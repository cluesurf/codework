void setup() {
  int counter = 5;
  int before = counter++;
  int after = ++counter;
  println(before + " " + after + " " + counter);
  exit();
}
