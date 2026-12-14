let isReady = true;
let hasError = false;

let canProceed = isReady && !hasError;
let isBlocked = !isReady || hasError;
// Integers like 1 are rejected where bool is required.

assert(canProceed);
assert(!isBlocked);
