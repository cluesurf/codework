probe-count = 0

safe-divides = (divisor, dividend) ->
  divisor != 0 and (dividend % divisor == 0)

probe-side-effect = ->
  probe-count := probe-count + 1
  true

divides = safe-divides 0, 10
skipped = true or probe-side-effect!
console.log divides, skipped, probe-count
