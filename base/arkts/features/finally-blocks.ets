export function runWithCleanup(shouldFail: boolean, log: string[]): void {
  try {
    log.push("open");
    if (shouldFail) {
      throw new Error("simulated failure");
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
} catch (_error) {
  // Cleanup in `finally` already ran before the error propagated.
}

console.log(okLog, failLog);
