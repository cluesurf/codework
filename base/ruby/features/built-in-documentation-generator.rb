# Generate browsable HTML reference docs with: rdoc pricing.rb

# Calculates the final price including sales tax.
#
# +price+:: base numeric price before tax
# +rate+:: fractional tax rate such as 0.08 for 8%
#
# Returns the tax-inclusive total as a Float.
def add_tax(price, rate)
  price * (1.0 + rate)
end

puts format("%.2f", add_tax(100.0, 0.08))
