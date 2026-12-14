def apply_twice(fn, value)
  fn.call(fn.call(value))
end

result = apply_twice(->(x) { x + 3 }, 4)
puts result
