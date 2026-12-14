function parsePositive(text : String) : int {
  var value = Integer.parseInt(text)
  if (value <= 0) {
    throw new IllegalArgumentException("expected positive integer, got ${value}")
  }
  return value
}

function safePositive(text : String) : int {
  try {
    return parsePositive(text)
  } catch (error : IllegalArgumentException) {
    return 0
  }
}

print(safePositive("12"))
print(safePositive("-4"))
