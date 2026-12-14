fn main() -> i32 {
  let isReady: bool = true;
  let hasError: bool = false;
  let canProceed: bool = isReady && !hasError;
  let blocked: bool = !isReady || hasError;
  // Passing integer 1 where bool is required is a static type error.
  if canProceed && !blocked {
    return 0;
  }
  return 1;
}
