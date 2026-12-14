// Build standalone native binary: bun build --compile native-compilation.js --outfile hello
function greet(name) {
  return `Hello, ${name}!`
}

console.log(greet('Ada'))
