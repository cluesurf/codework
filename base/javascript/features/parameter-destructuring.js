function manhattan({ x, y }) {
  return Math.abs(x) + Math.abs(y)
}

console.log(manhattan({ x: -3, y: 4 }))
console.log(manhattan({ x: 0, y: 5 }))
