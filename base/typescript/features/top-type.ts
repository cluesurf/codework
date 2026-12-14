function describeAny(value: unknown): string {
  if (typeof value === 'string') return value
  if (typeof value === 'number') return String(value)
  if (typeof value === 'boolean') return String(value)
  return typeof value
}

console.log(describeAny(42))
console.log(describeAny('ok'))
console.log(describeAny(true))
