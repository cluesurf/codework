export function circleArea(radius: number): number {
  const π = 3.14159;
  const δ = radius * radius;
  return π * δ;
}

console.log(circleArea(2));
console.log(circleArea(1));
