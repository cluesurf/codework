// Canonical indentation and spacing produced by openscad-format / topiary
function greet(name) =
  str("Hello, ", name, "!");

module banner(name) {
  echo(greet(name));
}

banner("Ada");
