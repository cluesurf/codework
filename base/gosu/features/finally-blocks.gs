uses java.util.ArrayList

function runWithCleanup(shouldFail : boolean, log : List<String>) {
  log.add("open")
  try {
    if (shouldFail) {
      throw new IllegalStateException("simulated failure")
    }
  } finally {
    log.add("closed")
  }
}

var okLog = new ArrayList<String>()
runWithCleanup(false, okLog)
print(okLog)

var failLog = new ArrayList<String>()
try {
  runWithCleanup(true, failLog)
} catch (error : IllegalStateException) {
  print("${failLog} (${error.Message})")
}
