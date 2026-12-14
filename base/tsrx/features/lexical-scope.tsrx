const base = 10

export function addBase(x: number): number {
  return x + base
}

export function callWithShadow(): number {
  const base = 100
  void base
  return addBase(5)
}

console.log(callWithShadow())
