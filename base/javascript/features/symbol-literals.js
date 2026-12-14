const left = Symbol.for('ready')
const right = Symbol.for('ready')
const paused = Symbol.for('paused')

console.log(left === right)
console.log(left === paused)
console.log(Symbol.keyFor(left))
