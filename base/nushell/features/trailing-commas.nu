let colors = [
  "red",
  "green",
  "blue",
]

def join-two [
  first: string,
  second: string,
]: nothing -> string {
  $"($first)-($second)"
}

print ($colors | length)
print (join-two "red" "blue")
