proc classify(temp: int): string =
  let tier =
    if temp >= 30: "hot"
    elif temp >= 15: "mild"
    else: "cold"
  tier

echo classify(32)
echo classify(20)
echo classify(5)
