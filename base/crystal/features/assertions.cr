require "spec"

def positive_ratio(numerator : Int32, denominator : Int32) : Int32
  denominator.should be > 0
  numerator // denominator
end

puts positive_ratio(10, 2)

begin
  positive_ratio(10, 0)
rescue ex : Spec::AssertionFailed
  puts "assertion failed: #{ex.message}"
end
