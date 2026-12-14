parsePositive = (text) ->
  value = Number text
  throw new Error "must be positive" unless value > 0
  value

safeParse = (text) ->
  try
    parsePositive text
  catch
    0

console.log safeParse("-4"), safeParse("12")
