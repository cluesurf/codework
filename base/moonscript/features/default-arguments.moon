greet = (name, punctuation = "!") ->
  "Hello, #{name}#{punctuation}"

print greet "Ada"
print greet "Ada", "?"
