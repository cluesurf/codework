let
  parity =
    n:
    let
      label = if (n - (n / 2) * 2) == 0 then "even" else "odd";
    in
    label;
in
assert parity 4 == "even";
assert parity 7 == "odd";
{
  inherit parity;
  four = parity 4;
  seven = parity 7;
}
