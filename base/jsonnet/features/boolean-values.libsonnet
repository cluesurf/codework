local isReady = true;
local hasError = false;

// Jsonnet enforces strict booleans: using 1 as an `if` condition raises a type error.
{
  canProceed: isReady && !hasError,    // true
  shouldStop: !isReady || hasError,    // false
  comparison: false || (3 > 5),        // false
  isBoolType: std.type(true) == 'boolean',
}
