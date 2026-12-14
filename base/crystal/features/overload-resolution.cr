def describe(value : Int32) : String
  "int: #{value}"
end

def describe(value : String) : String
  "text: #{value}"
end

def describe(first : Int32, second : Int32) : String
  "pair: #{first + second}"
end

puts describe(42)
puts describe("hi")
puts describe(3, 4)
