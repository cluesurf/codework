// Official Dafny Language Server: `dafny server`
// Hovering on Greet reports: function Greet(name: string): string
function Greet(name: string): string
{
  "Hello, " + name + "!"
}

method Main() {
  var message := Greet("Ada");
  assert message == "Hello, Ada!";
  print message, "\n";
}
