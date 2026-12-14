// Jsonnet local bindings are mutually recursive, so nested function scopes
// cleanly shadow `value` with a transformed binding without self-recursion.
local shadowChain() =
  local value = '42';
  (function(value)
    (function(value) value)(value * 2)
  )(std.parseInt(value));

{
  finalValue: shadowChain(),   // 84
}
