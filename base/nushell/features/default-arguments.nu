def greet [name: string, punctuation: string = "!"]: nothing -> string {
  $"Hello, ($name)($punctuation)"
}

print (greet "Ada")
print (greet "Ada" "?")
