probe_count = 0
probe_side_effect = ->
  probe_count += 1
  true

safe_divides = (divisor, dividend) ->
  divisor ~= 0 and (dividend % divisor == 0)

print safe_divides(0, 10), (true or probe_side_effect!), probe_count
