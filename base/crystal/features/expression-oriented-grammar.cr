def parity(n : Int32) : String
  label = if n % 2 == 0
            "even"
          else
            "odd"
          end
  label
end

puts parity(4)
puts parity(7)
