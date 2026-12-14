// Executed on V8/JavaScriptCore where hot loops tier up to native machine code at runtime.
function sumStep(limit: number): number {
  let total = 0
  for (let i = 1; i <= limit; i += 1) {
    total += i
  }
  return total
}

console.log(sumStep(100000))
