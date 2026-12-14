export function recordSign(n, log) {
  if (n > 0) {
    log.push('pos')
  } else if (n === 0) {
    log.push('zero')
  } else {
    log.push('neg')
  }
  return log
}

export const sampleLogs = [recordSign(4, []), recordSign(0, []), recordSign(-9, [])]
