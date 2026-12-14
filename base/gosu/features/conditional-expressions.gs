function classify(temp : int) : String {
  final var tier = temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold")
  return tier
}

print(classify(32))
print(classify(20))
print(classify(5))
