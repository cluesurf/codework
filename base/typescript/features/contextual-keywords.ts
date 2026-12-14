export function contextualDemo(input: number): number {
  const get = input
  const box = {
    get value(): number {
      return get * 2
    },
  }
  return box.value
}

console.log(contextualDemo(5))
