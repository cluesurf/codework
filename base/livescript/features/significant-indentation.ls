classify-sign = (n) ->
  if n > 0
    "positive"
  else if n == 0
    "zero"
  else
    "negative"

console.log classify-sign 5
console.log classify-sign 0
console.log classify-sign -3
