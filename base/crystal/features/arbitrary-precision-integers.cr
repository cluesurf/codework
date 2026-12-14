require "big"

def factorial(n : Int32) : BigInt
  result = 1.to_big_i
  (2..n).each { |i| result *= i }
  result
end

puts 2.to_big_i ** 100
puts factorial(30)
