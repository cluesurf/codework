void OnStart() {
   bool isReady = true;
   bool hasError = false;
   bool canProceed = isReady && !hasError;
   bool isBlocked = !isReady || hasError;
   bool fromInt = (bool)1;
   Print(canProceed, " ", isBlocked, " ", fromInt);
}
