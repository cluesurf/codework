let colors = [
    "red",
    "green",
    "blue",
]

func joinTwo(
    _ first: String,
    _ second: String,
) -> String {
    "\(first)-\(second)"
}

print(colors.count)
print(joinTwo(
    "red",
    "blue",
))
