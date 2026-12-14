require "bigdecimal"

sum = BigDecimal("0.1") + BigDecimal("0.2")
total = BigDecimal("19.99") * BigDecimal("3")

puts sum == BigDecimal("0.3")
puts total.to_s("F")
