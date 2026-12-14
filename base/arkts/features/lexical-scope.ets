const base: number = 10;

export function addBase(x: number): number {
  return x + base;
}

export function callWithShadowedBase(): [number, number] {
  const base: number = 100;
  return [addBase(5), base];
}

console.log(callWithShadowedBase());
