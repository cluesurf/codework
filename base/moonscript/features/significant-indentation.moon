classify_sign = (n) ->
  if n > 0
    "positive"
  elseif n == 0
    "zero"
  else
    "negative"

print classify_sign(5), classify_sign(0), classify_sign(-2)
