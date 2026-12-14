export function describe(value: number): string
export function describe(value: string): string
export function describe(first: number, second: number): string
export function describe(first: number | string, second?: number): string {
  if (typeof first === 'string') {
    return `text: ${first}`
  }
  if (second !== undefined) {
    return `pair: ${first + second}`
  }
  return `int: ${first}`
}

console.log(describe(42))
console.log(describe('hi'))
console.log(describe(3, 4))
