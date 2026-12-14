let classify = (temp: int): string => {
  let tier = if temp >= 30 {
    "hot"
  } else if temp >= 15 {
    "mild"
  } else {
    "cold"
  }
  tier
}

assert(classify(32) == "hot")
assert(classify(20) == "mild")
assert(classify(5) == "cold")
Console.log((classify(32), classify(20), classify(5)))
