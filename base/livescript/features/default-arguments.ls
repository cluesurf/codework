greet = (name, punctuation = "!") ->
  "Hello, #{name}#{punctuation}"

console.log greet "Ada"
console.log greet "Ada", "?"
