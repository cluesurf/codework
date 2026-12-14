let colors = [
  "red",
  "green",
  "blue",
]

proc joinTwo(
  first: string,
  second: string,
): string =
  first & "-" & second

echo colors.len
echo joinTwo("red", "blue",)
