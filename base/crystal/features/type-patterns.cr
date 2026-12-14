def describe_any(obj : Object) : Int32
  case obj
  when Int32
    obj * 2
  when String
    obj.size
  else
    0
  end
end

puts describe_any(21)
puts describe_any("hello")
puts describe_any(true)
