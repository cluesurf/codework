const items = [1, 2, 3]
const doubled = items.map(x => x * 2)
const total = doubled.reduce((sum, x) => sum + x, 0)
console.log(total)
