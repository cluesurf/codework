record-sign = (n, log) ->
  if n > 0
    log.push "pos"
  else if n == 0
    log.push "zero"
  else
    log.push "neg"

log = []
record-sign -2, log
record-sign 0, log
record-sign 8, log
console.log log
