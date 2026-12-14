let doubledSum = () => {
  let numbers = [1, 2, 3]
  let doubled = numbers->Array.map(n => n * 2)
  doubled->Array.reduce(0, (acc, n) => acc + n)
}

let total = doubledSum()
assert(total == 12)
Console.log(total)
