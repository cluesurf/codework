proc recordSign(n: int, log: var seq[string]) =
  if n > 0:
    log.add("pos")
  elif n == 0:
    log.add("zero")
  else:
    log.add("neg")

var log: seq[string] = @[]
recordSign(4, log)
recordSign(0, log)
recordSign(-9, log)
echo log
