Scalar isReady / 1 /, hasError / 0 /;
Scalar readyAndClean, failedState;
readyAndClean = isReady and (not hasError);
failedState   = (not isReady) or hasError;
Display readyAndClean, failedState;
