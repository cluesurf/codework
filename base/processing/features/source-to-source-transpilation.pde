// Processing preprocesses this .pde sketch into a Java PApplet subclass before compiling.
String greet(String name) {
  return "Hello, " + name + "!";
}

void setup() {
  println(greet("Ada"));
  exit();
}
