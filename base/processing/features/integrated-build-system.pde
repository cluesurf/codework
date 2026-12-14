// Build target greet_cli via `processing-java --sketch=/path/to/greet_cli --build`.
String greet(String name) {
  return "Hello, " + name + "!";
}

void setup() {
  println(greet("Ada"));
  exit();
}
