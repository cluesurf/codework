module Booleans

tuple[bool, bool] checkFlags() {
    bool isReady = true;
    bool hasError = false;
    // Strict boolean type: integers like 1 cannot be used as bool
    return <isReady && !hasError, !isReady || hasError>;
}
