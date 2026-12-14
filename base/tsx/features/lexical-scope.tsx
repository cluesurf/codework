const base = 10;

export function addBase(value: number): number {
  return value + base;
}

export function callWithLocalBase(): number {
  const base = 100;
  void base;
  return addBase(5);
}

console.log(callWithLocalBase());
