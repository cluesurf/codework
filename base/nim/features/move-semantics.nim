proc consume(text: sink string): int =
  text.len

proc demo(): int =
  var ownedText = "hello"
  let length = consume(move ownedText)
  length

echo demo()
