parse-positive = (text) ->
  n = Number text
  throw new Error "non-positive" unless n > 0
  n

safe-parse = (text) ->
  try
    parse-positive text
  catch
    0

console.log safe-parse("-4"), safe-parse("12")
