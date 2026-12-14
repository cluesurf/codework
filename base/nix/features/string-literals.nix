let
  greeting = "Hello, \"world\"\n";
  length = builtins.stringLength greeting;
in
assert length == 15;
assert builtins.substring 7 7 greeting == "\"world\"";
{
  inherit greeting length;
}
