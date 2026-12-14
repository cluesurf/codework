param missingTimeout int? = null
param zeroTimeout int? = 0

output resolvedDefault int = missingTimeout ?? 30
output preservedZero int = zeroTimeout ?? 30
