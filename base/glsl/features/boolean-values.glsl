#version 460 core

bvec2 evaluateBooleans() {
    bool isReady = true;
    bool hasError = false;
    bool canProceed = isReady && !hasError;  // true
    bool blocked = !isReady || hasError;     // false
    // if (1) {} // compile error: int cannot be used as bool
    return bvec2(canProceed, blocked);
}
