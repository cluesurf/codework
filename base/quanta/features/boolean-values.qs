contract LogicFlags {
  entry verify_booleans() {
    let isReady: bool = true;
    let hasError: bool = false;
    let canProceed: bool = isReady && !hasError;
    let failed: bool = !isReady || hasError;
    guard canProceed == true;
    guard failed == false;
    // Integer 1 cannot be used where a bool is required
  }
}
