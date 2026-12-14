recordSign = (n, log) ->
  if n > 0
    log.push "pos"
  else if n is 0
    log.push "zero"
  else
    log.push "neg"

entries = []
recordSign n, entries for n in [4, 0, -2]
console.log entries
