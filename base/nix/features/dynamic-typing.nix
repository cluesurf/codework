let
  dynamicSequence =
    let
      slot = 10;
      sum = slot + 5;
    in
    let
      slot = "ten";
      len = builtins.stringLength slot;
    in
    [ sum len ];
in
assert dynamicSequence == [ 15 3 ];
{
  inherit dynamicSequence;
}
