# Nullable return type checked via RBS + Steep (String?):
# rbs_inline: enabled

#: (String) -> String?
def find_city(code)
  code == "BKY" ? "Berkeley" : nil
end

#: (String) -> String
def city_or_unknown(code)
  city = find_city(code)
  city.nil? ? "unknown" : city
end

puts city_or_unknown("BKY")
puts city_or_unknown("ZZZ")
