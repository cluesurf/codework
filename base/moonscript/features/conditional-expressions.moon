temp = 22
tier = if temp >= 30
  "hot"
elseif temp >= 15
  "mild"
else
  "cold"

print tier
