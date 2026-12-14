let counter = 5
const before = counter++
const after = ++counter

console.log(before, after, counter)
console.log(before === 5 && after === 7 && counter === 7)
