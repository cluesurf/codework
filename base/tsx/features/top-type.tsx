export function describeAny(value: unknown): string {
  if (typeof value === "string") {
    return value;
  }
  if (typeof value === "number" || typeof value === "boolean") {
    return String(value);
  }
  return "other";
}

console.log(describeAny(42));
console.log(describeAny("ok"));
console.log(describeAny(true));
