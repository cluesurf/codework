function sumThree(first, second, third) {
  return first + second + third
}

const numbers = [4, 5, 6]
console.log(sumThree(...numbers))
console.log(sumThree(...[10, -3, 2]))
