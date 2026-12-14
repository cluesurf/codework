require "big"

sum = BigDecimal.new("0.1") + BigDecimal.new("0.2")
expected = BigDecimal.new("0.3")
total = BigDecimal.new("19.99") * BigDecimal.new("3")

puts sum == expected
puts total
