const base = 10

function addBase(x) {
  return x + base
}

function runCaller() {
  const base = 100
  return addBase(5)
}

console.log(runCaller())
