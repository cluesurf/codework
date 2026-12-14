export let probeCount: number = 0;

export function safeDivides(divisor: number, dividend: number): boolean {
  return divisor !== 0 && dividend % divisor === 0;
}

export function probeSideEffect(): boolean {
  probeCount += 1;
  return true;
}

const dividesZero: boolean = safeDivides(0, 10);
const shortCircuited: boolean = true || probeSideEffect();

console.log(dividesZero, shortCircuited, probeCount);
