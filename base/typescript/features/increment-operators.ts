export function stepCounter(): { before: number; after: number; final: number } {
  let counter = 5
  const before = counter++
  const after = ++counter
  return { before, after, final: counter }
}

console.log(stepCounter())
