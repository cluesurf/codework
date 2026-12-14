// Inline if / elif / else expression initializes an immutable binding
let temp = 22
let tier = if temp >= 30: "hot" elif temp >= 15: "mild" else: "cold"

assert tier == "mild"
print(tier)
