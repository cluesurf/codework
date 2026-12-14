isReady = true;
hasError = false;

canProceed = isReady && !hasError;
isBlocked = !isReady || hasError;
printf("proceed=%d blocked=%d logical(true)=%d logical(1)=%d\n", ...
  canProceed, isBlocked, islogical(true), islogical(1));
