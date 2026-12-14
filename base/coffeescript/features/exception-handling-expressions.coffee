parseOrDefault = (text, fallback) ->
  try
    value = parseInt text, 10
    throw new Error "bad int" if Number.isNaN value
    value
  catch
    fallback

console.log parseOrDefault("42", 0), parseOrDefault("abc", -1)
