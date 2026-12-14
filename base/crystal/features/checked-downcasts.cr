def string_length_or_minus_one(value : Object) : Int32
  if text = value.as?(String)
    text.size
  else
    -1
  end
end

puts string_length_or_minus_one("hello")
puts string_length_or_minus_one(42)
