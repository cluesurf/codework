import std/strformat

proc formatRow(label: string, value: float): string =
  let row = fmt"{label:<6}={value:.2f}"
  row

echo formatRow("pi", 3.14159)
echo formatRow("e", 2.71828)
