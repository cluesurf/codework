// Type narrowing and TSRX compile-time guards prune unreachable branch operations.
export function stringifyValue<T extends string | number>(value: T): number {
  const current: string | number = value
  if (typeof current === 'string') {
    return current.length
  }
  return current + 1
}

console.log(stringifyValue('hello'))
console.log(stringifyValue(10))
