record_sign = (n, log) ->
  if n > 0
    table.insert log, "pos"
  elseif n == 0
    table.insert log, "zero"
  else
    table.insert log, "neg"

log = {}
record_sign 3, log
record_sign 0, log
record_sign -5, log
print table.concat log, ", "
