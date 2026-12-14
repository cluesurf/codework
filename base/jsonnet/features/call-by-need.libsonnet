// Jsonnet evaluates arguments by need: unused arguments are never forced,
// and repeated references to the same parameter reuse the cached thunk result.
local computeScore() = std.trace('computed score once', 21);
local addSelf(lazyValue) = lazyValue + lazyValue;
local ignoreFirst(lazyValue, fallback) = fallback;

{
  ignored: ignoreFirst(error 'never evaluated', 9),   // 9
  doubled: addSelf(computeScore()),                   // 42 (traced once)
}
