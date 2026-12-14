def measure(value : String | Int32) : Int32
  if value.is_a?(String)
    value.size
  else
    value
  end
end

puts measure("ada")
puts measure(42)
