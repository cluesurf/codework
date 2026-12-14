// Trailing commas accepted in multi-line constants and parameter lists
const list<string> COLORS = [
  "red",
  "green",
  "blue",
]

service TextService {
  string joinTwo(
    1: required string first,
    2: required string second,
  ),
}
