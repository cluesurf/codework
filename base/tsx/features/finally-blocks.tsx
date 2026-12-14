export function runWithCleanup(shouldFail: boolean, log: string[]): void {
  log.push("open");
  try {
    if (shouldFail) {
      throw new Error("operation failed");
    }
  } finally {
    log.push("closed");
  }
}

const okLog: string[] = [];
runWithCleanup(false, okLog);

const failLog: string[] = [];
try {
  runWithCleanup(true, failLog);
} catch {
  // Expected error after cleanup ran.
}

console.log(okLog, failLog);
