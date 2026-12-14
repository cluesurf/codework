def count_digits(number)
  digits = 0
  loop do
    digits += 1
    number /= 10
    break unless number > 0
  end
  digits
end

puts count_digits(0)
puts count_digits(4096)
