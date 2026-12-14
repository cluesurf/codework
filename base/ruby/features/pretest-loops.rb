def halvings(number)
  steps = 0
  while number > 1
    number /= 2
    steps += 1
  end
  steps
end

puts halvings(16)
puts halvings(1)
