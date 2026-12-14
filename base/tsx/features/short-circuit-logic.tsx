export let probeCount = 0;

export function safeDivides(divisor: number, dividend: number): boolean {
  return divisor !== 0 && dividend % divisor === 0;
}

export function probeSideEffect(): boolean {
  probeCount += 1;
  return true;
}

const dividesZero = safeDivides(0, 10);
const shortCircuited = true || probeSideEffect();

console.log({ dividesZero, shortCircuited, probeCount });
