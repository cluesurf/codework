# Generate HTML API documentation with: crystal docs

# Adds a fractional tax rate to a base price.
#
# ```
# add_tax(100.0, 0.08) # => 108.0
# ```
def add_tax(price : Float64, rate : Float64) : Float64
  price * (1.0 + rate)
end

puts add_tax(100.0, 0.08)
