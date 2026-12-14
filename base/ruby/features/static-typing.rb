# Static type checking via RBS inline annotations (steep check / rbs-inline):
# rbs_inline: enabled

#: (Integer, Integer) -> Integer
def line_total(unit_price, quantity)
  unless unit_price.is_a?(Integer) && quantity.is_a?(Integer)
    raise TypeError, "expected Integer arguments"
  end
  unit_price * quantity
end

puts line_total(15, 3)
