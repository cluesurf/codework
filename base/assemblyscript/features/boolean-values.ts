export function checkBooleans(): bool {
  const isReady: bool = true;
  const hasError: bool = false;
  const readyAndClean: bool = isReady && !hasError;
  const blocked: bool = !isReady || hasError;
  const comparison: bool = false || (3 > 5);
  return readyAndClean && !blocked && !comparison && isBoolean<bool>();
}

assert(checkBooleans());
// Compile error: `i32` cannot be passed where `bool` is required without explicit conversion.
