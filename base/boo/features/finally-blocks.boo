import System
import System.Collections.Generic

def runWithCleanup(shouldFail as bool, log as List[of string]):
    try:
        log.Add("open")
        if shouldFail:
            raise InvalidOperationException("forced failure")
    ensure:
        log.Add("closed")

normalLog = List[of string]()
runWithCleanup(false, normalLog)
print(join(normalLog, ", "))  # open, closed

failingLog = List[of string]()
try:
    runWithCleanup(true, failingLog)
except error as InvalidOperationException:
    print("caught: $(error.Message)")
print(join(failingLog, ", "))  # open, closed
