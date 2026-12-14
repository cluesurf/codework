export function runWithCleanup(shouldFail, log) {
  log.push('open')
  try {
    if (shouldFail) {
      throw new Error('operation failed')
    }
    return 'ok'
  } finally {
    log.push('closed')
  }
}
