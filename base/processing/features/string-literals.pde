void setup() {
  String greeting = "Hello, \"world\"\n";
  boolean endsWithNewline = greeting.endsWith("\n");
  println(greeting.length() + " " + endsWithNewline);
  exit();
}
