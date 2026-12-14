inRange = (score) ->
  0 < score <= 100

console.log inRange(0), inRange(75), inRange(100), inRange(101)
