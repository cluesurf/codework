def parse_positive(text)
  value = Integer(text, 10)
  raise ArgumentError, "expected positive integer" if value <= 0
  value
end

def safe_positive(text)
  parse_positive(text)
rescue ArgumentError
  0
end

puts safe_positive("12")
puts safe_positive("-4")
