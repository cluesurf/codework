fun checkFlags(): Bool {
    let isReady: Bool = true;
    let hasError: Bool = false;
    let ok: Bool = isReady && !hasError;
    let failed: Bool = !isReady || hasError;
    // Tact enforces strict Bool: `if (1)` is a compile-time type error
    return ok && !failed;
}
