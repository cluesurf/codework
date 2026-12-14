const base = 10

function addBase(x: number): number {
  return x + base
}

function runCaller(): number {
  const base = 100
  void base
  return addBase(5)
}

console.log(runCaller())
