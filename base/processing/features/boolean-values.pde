void setup() {
  boolean isReady = true;
  boolean hasError = false;
  boolean ok = isReady && !hasError;
  boolean failed = !isReady || hasError;
  // Non-boolean values like `if (1)` are rejected by the compiler.
  println(ok + " " + failed);
  exit();
}
