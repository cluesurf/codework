classify <- function(temperature) {
  tier <- if (temperature >= 30) {
    "hot"
  } else if (temperature >= 15) {
    "mild"
  } else {
    "cold"
  }
  tier
}

print(classify(32))
print(classify(20))
print(classify(5))
