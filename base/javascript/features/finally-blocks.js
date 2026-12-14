function runWithCleanup(shouldFail, log) {
  try {
    log.push('open')
    if (shouldFail) {
      throw new Error('operation failed')
    }
  } finally {
    log.push('closed')
  }
}

const normalLog = []
runWithCleanup(false, normalLog)

const failedLog = []
try {
  runWithCleanup(true, failedLog)
} catch (error) {
  console.log(error.message)
}

console.log(normalLog, failedLog)
