export function shadowValue(): number {
  const value = "42";
  const parseStep = (value: number): number => {
    const doubleStep = (value: number): number => value;
    return doubleStep(value * 2);
  };
  return parseStep(Number.parseInt(value, 10));
}

console.log(shadowValue());
