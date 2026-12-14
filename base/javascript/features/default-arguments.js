function greet(name, punctuation = '!') {
  return `Hello, ${name}${punctuation}`
}

console.log(greet('Ada'))
console.log(greet('Ada', '?'))
