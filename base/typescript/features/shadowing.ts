export function shadowValue(): number {
  const value = '42'
  const parseAndDouble = (value: number): number => {
    const doubleBinding = (value: number): number => value
    return doubleBinding(value * 2)
  }
  return parseAndDouble(Number.parseInt(value, 10))
}

console.log(shadowValue())
