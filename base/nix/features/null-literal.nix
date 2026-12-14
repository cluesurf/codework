let
  nickname = null;
  displayName =
    value:
    if value == null then
      "guest"
    else
      value;
in
assert displayName nickname == "guest";
assert displayName "Ada" == "Ada";
assert displayName "" == "";
{
  inherit displayName;
  absent = displayName null;
  named = displayName "Ada";
}
