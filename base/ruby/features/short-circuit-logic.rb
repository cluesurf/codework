def safe_divides?(divisor, dividend)
  divisor != 0 && (dividend % divisor == 0)
end

probe_count = 0
probe_side_effect = lambda do
  probe_count += 1
  true
end

puts safe_divides?(0, 10)
puts(true || probe_side_effect.call)
puts probe_count
