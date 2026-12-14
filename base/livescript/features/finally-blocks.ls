run-with-cleanup = (should-fail, log) ->
  try
    log.push "open"
    throw new Error "boom" if should-fail
  finally
    log.push "closed"

log = []
try run-with-cleanup true, log
console.log log
