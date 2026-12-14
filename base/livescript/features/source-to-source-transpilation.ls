# Transpile to JavaScript and run: lsc -c greet.ls && node greet.js
greet = (name) -> "Hello, #{name}!"

console.log greet "Ada"
