probeCount = 0
probeSideEffect = ->
  probeCount += 1
  true

safeDivides = (divisor, dividend) ->
  divisor isnt 0 and dividend % divisor is 0

console.log safeDivides(0, 10), true or probeSideEffect(), probeCount
