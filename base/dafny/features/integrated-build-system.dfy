// Built-in project manifest `dfyconfig.toml`:
//   includes = ["src/**/*.dfy"]
// Build executable target natively:
//   dafny build --output:greet-cli dfyconfig.toml
function Greet(name: string): string
{
  "Hello, " + name + "!"
}

method Main(args: seq<string>) {
  var name := if |args| > 1 then args[1] else "Ada";
  print Greet(name), "\n";
}
