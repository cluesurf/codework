function applyTwice<T>(fn: (value: T) => T, value: T): T {
  return fn(fn(value))
}

const result = applyTwice((x: number) => x + 3, 4)
console.log(result)
