init {
  bool isReady = true;
  bool hasError = false;
  bool canProceed = isReady && !hasError;
  bool failed = !isReady || hasError;
  assert(canProceed == true && failed == false)
}
