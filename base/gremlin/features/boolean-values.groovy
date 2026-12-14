boolean isReady = true
boolean hasError = false

boolean canProceed = isReady && !hasError
boolean blocked = !isReady || hasError
boolean explicitCheck = (1 != 0)

assert canProceed == true
assert blocked == false
assert explicitCheck == true
