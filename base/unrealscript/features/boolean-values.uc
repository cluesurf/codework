class BooleanDemo extends Object;

function bool EvaluateFlags() {
    local bool bIsReady, bHasError;
    local bool bCanProceed, bIsBlocked;
    bIsReady = true;
    bHasError = false;
    bCanProceed = bIsReady && !bHasError;
    bIsBlocked = !bIsReady || bHasError;
    return bCanProceed && !bIsBlocked;
}
