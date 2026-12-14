def halvings(n : Int32) : Int32
  steps = 0
  while n > 1
    n //= 2
    steps += 1
  end
  steps
end

puts halvings(16)
puts halvings(1)
