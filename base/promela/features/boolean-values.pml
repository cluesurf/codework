init {
  bool isReady = true;
  bool hasError = false;
  bool canProceed = isReady && !hasError;
  bool blocked = !isReady || hasError;
  assert(canProceed == true);
  assert(blocked == false);
}
