export function runWithCleanup(shouldFail: boolean, log: string[]): void {
  log.push('open')
  try {
    if (shouldFail) {
      throw new Error('operation failed')
    }
  } finally {
    log.push('closed')
  }
}

const normalLog: string[] = []
runWithCleanup(false, normalLog)
console.log(normalLog)

const errorLog: string[] = []
try {
  runWithCleanup(true, errorLog)
} catch {
  console.log(errorLog)
}
