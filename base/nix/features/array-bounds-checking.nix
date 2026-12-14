let
  readAt = nums: index: builtins.elemAt nums index;
  nums = [ 10 20 30 ];
  valid = readAt nums 2;
  outOfBounds = builtins.tryEval (readAt nums 5);
in
assert valid == 30;
assert !outOfBounds.success;
{
  inherit valid;
  outOfBoundsRejected = !outOfBounds.success;
}
