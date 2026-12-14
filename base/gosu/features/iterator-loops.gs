function totalChars(words : List<String>) : int {
  var total = 0
  for (word in words) {
    total += word.length()
  }
  return total
}

print(totalChars({"ant", "bear", "cat"}))
print(totalChars({}))
