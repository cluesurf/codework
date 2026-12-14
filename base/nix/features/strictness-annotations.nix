# `builtins.seq` forces the accumulator eagerly at every step instead of building thunks.
let
  strictSum =
    accumulator: items:
    builtins.seq accumulator (
      if items == [ ] then
        accumulator
      else
        strictSum (accumulator + builtins.head items) (builtins.tail items)
    );
  forcedError = builtins.tryEval (strictSum (throw "boom") [ ]);
in
assert strictSum 0 [ 1 2 3 4 5 ] == 15;
assert !forcedError.success;
{
  inherit strictSum;
  total = strictSum 0 [ 1 2 3 4 5 ];
  errorForcedImmediately = !forcedError.success;
}
