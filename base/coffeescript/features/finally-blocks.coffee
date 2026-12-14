runWithCleanup = (shouldFail, log) ->
  try
    log.push "open"
    throw new Error "boom" if shouldFail
  finally
    log.push "closed"

logA = []
runWithCleanup false, logA
logB = []
try runWithCleanup true, logB catch then null
console.log logA, logB
