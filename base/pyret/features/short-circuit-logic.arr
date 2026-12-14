var probe-count = 0

fun probe-side-effect() -> Boolean block:
  probe-count := probe-count + 1
  true
end

fun safe-divides(divisor :: Number, dividend :: Number) -> Boolean:
  (divisor <> 0) and (num-modulo(dividend, divisor) == 0)
end

check:
  safe-divides(0, 10) is false
  (true or probe-side-effect()) is true
  probe-count is 0
end
