let
  greet =
    {
      name,
      punctuation ? "!",
    }:
    "Hello, ${name}${punctuation}";
in
assert greet { name = "Ada"; } == "Hello, Ada!";
assert greet { name = "Ada"; punctuation = "?"; } == "Hello, Ada?";
{
  inherit greet;
  defaulted = greet { name = "Ada"; };
  overridden = greet { name = "Ada"; punctuation = "?"; };
}
