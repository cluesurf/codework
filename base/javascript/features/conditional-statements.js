function recordSign(value, log) {
  if (value > 0) {
    log.push('pos')
  } else if (value === 0) {
    log.push('zero')
  } else {
    log.push('neg')
  }
}

const log = []
recordSign(4, log)
recordSign(0, log)
recordSign(-9, log)
console.log(log)
