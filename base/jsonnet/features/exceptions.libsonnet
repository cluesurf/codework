// Jsonnet signals failures with `error` expressions; guards let callers
// choose a fallback value because pure Jsonnet has no try/catch block.
local parsePositive(text) =
  local value = std.parseInt(text);
  if value <= 0 then error ('non-positive value: ' + text) else value;

local safePositive(text) =
  local value = std.parseInt(text);
  if value > 0 then parsePositive(text) else 0;

{
  parsePositive:: parsePositive,
  valid: safePositive('12'),       // 12
  fallback: safePositive('-4'),    // 0
}
