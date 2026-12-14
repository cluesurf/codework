mp def booleanLogic : Bool × Bool := do
  let isReady : Bool := true
  let hasError : Bool := false
  -- Integer `1` is rejected where `Bool` is required
  let canStart := isReady && !hasError
  let hasFailure := !isReady || hasError
  return (canStart, hasFailure)

#eval booleanLogic -- (true, false)
