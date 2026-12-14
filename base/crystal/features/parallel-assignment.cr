def swap(a : Int32, b : Int32) : {Int32, Int32}
  a, b = b, a
  {a, b}
end

puts swap(1, 2).inspect
