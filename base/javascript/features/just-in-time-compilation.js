// Hot arithmetic loops tier up dynamically to native machine code in V8 and JavaScriptCore.
function sumStep(limit) {
  let total = 0
  for (let i = 1; i <= limit; i += 1) {
    total += i
  }
  return total
}

console.log(sumStep(100000))
