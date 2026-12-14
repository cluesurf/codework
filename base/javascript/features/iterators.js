function oddSquareSum(numbers) {
  return numbers
    .values()
    .filter((value) => value % 2 !== 0)
    .map((value) => value * value)
    .reduce((total, value) => total + value, 0)
}

console.log(oddSquareSum([1, 2, 3, 4, 5]))
