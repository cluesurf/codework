function Greet(name: string, punctuation: string := "!"): string
{
  "Hello, " + name + punctuation
}

method Main() {
  var excited := Greet("Ada");
  var puzzled := Greet("Ada", "?");
  assert excited == "Hello, Ada!";
  assert puzzled == "Hello, Ada?";
  print excited, " | ", puzzled, "\n";
}
