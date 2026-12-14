#let record-sign(number, log) = {
  if number > 0 {
    log.push("pos")
  } else if number == 0 {
    log.push("zero")
  } else {
    log.push("neg")
  }
  log
}

#assert.eq(record-sign(4, ()), ("pos",))
#assert.eq(record-sign(0, ()), ("zero",))
#assert.eq(record-sign(-9, ()), ("neg",))
