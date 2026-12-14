proc runWithCleanup(shouldFail: bool, log: var seq[string]) =
  try:
    log.add("open")
    if shouldFail:
      raise newException(IOError, "operation failed")
  finally:
    log.add("closed")

var okLog: seq[string] = @[]
runWithCleanup(false, okLog)
echo okLog

var failLog: seq[string] = @[]
try:
  runWithCleanup(true, failLog)
except IOError:
  echo failLog
