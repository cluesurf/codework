// Hot arithmetic loops tier up to native machine code in V8 and JavaScriptCore.
export function sumStep(limit) {
  let total = 0
  for (let current = 1; current <= limit; current += 1) {
    total += current
  }
  return total
}

export function WarmupSummary() {
  return <output>{sumStep(100000)}</output>
}
