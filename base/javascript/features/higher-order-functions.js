function applyTwice(fn, value) {
  return fn(fn(value))
}

console.log(applyTwice(x => x + 3, 4))
console.log(applyTwice(x => x * 2, 3))
