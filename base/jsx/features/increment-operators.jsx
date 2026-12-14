export function incrementDemo() {
  let counter = 5
  const before = counter++
  const after = ++counter
  return { before, after, finalCounter: counter }
}
