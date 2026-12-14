// Every binding and object field in Jsonnet is immutable by default.
// State changes are expressed by deriving new values rather than mutating variables.
local base = 10;
local next = base + 5;
local count = std.foldl(function(total, step) total + step, [1, 1], 0);

{
  base: base,     // 10
  next: next,     // 15
  count: count,   // 2
}
