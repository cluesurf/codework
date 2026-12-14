// Transpile verified Dafny directly into readable JavaScript, Python, Go, Java, or C#:
//   dafny translate js source-to-source-transpilation.dfy
function Greet(name: string): string
{
  "Hello, " + name + "!"
}

method Main() {
  var message := Greet("Ada");
  assert message == "Hello, Ada!";
  print message, "\n";
}
