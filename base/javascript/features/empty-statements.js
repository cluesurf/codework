function sumNonZero(items) {
  let total = 0
  for (const value of items) {
    if (value === 0) ;
    else total += value
  }
  return total
}

console.log(sumNonZero([0, 4, 0, 6]))
console.log(sumNonZero([0, 0]))
