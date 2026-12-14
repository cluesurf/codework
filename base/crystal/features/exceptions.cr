def parse_positive(text : String) : Int32
  value = text.to_i
  raise ArgumentError.new("expected positive integer") if value <= 0
  value
end

def safe_positive(text : String) : Int32
  parse_positive(text)
rescue ArgumentError
  0
end

puts safe_positive("12")
puts safe_positive("-4")
