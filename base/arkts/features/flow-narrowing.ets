export function measure(value: string | number): number {
  if (typeof value === "string") {
    return value.length;
  }
  return value;
}

console.log(measure("ada"));
console.log(measure(42));
