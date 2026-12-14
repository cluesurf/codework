def find_city(code : String) : String?
  code == "BKY" ? "Berkeley" : nil
end

def city_or_unknown(code : String) : String
  find_city(code) || "unknown"
end

puts city_or_unknown("BKY")
puts city_or_unknown("ZZZ")
