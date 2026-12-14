let
  first = "Ada";
  last = "Lovelace";
  fullName = first + " " + last;
  version = "v" + "2";
in
assert fullName == "Ada Lovelace";
assert version == "v2";
{
  inherit fullName version;
}
