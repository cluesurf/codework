fun classify-temp(temp :: Number) -> String:
  tier = if temp >= 30:
    "hot"
  else if temp >= 15:
    "mild"
  else:
    "cold"
  end
  tier
where:
  classify-temp(32) is "hot"
  classify-temp(20) is "mild"
  classify-temp(5) is "cold"
end
