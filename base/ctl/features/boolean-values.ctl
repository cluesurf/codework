-- Distinct boolean truth constants with strict logical connectives
isReady <-> true
hasError <-> false
AG ((isReady && !hasError) <-> true)
AG ((!isReady || hasError) <-> false)
