def parse-positive [text: string]: nothing -> int {
  let value = ($text | into int)
  if $value <= 0 {
    error make { msg: $"expected a positive integer, got ($value)" }
  }
  $value
}

def safe-positive [text: string]: nothing -> int {
  try {
    parse-positive $text
  } catch {
    0
  }
}

print (safe-positive "12")
print (safe-positive "-4")
