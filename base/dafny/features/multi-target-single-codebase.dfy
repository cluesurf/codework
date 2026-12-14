// Compile one verified Dafny source tree to multiple target ecosystems:
//   dafny build --target:js multi-target-single-codebase.dfy
//   dafny build --target:go multi-target-single-codebase.dfy
function Greet(name: string): string
{
  "Hello, " + name + "!"
}

method Main() {
  var message := Greet("Ada");
  assert message == "Hello, Ada!";
  print message, "\n";
}
