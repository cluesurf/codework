let
  original = {
    name = "Ada";
    role = "member";
    active = true;
  };
  promoted = original // {
    role = "admin";
  };
in
assert promoted == { name = "Ada"; role = "admin"; active = true; };
assert original.role == "member";
{
  inherit original promoted;
}
