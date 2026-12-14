// Format Dafny source deterministically using the official formatter:
// dafny format formatter.dfy  (or `dafny format --check formatter.dfy`)
function Greet(name: string): string
{
  "Hello, " + name + "!"
}

method Main() {
  print Greet("Ada"), "\n";
}
