export function formatId(id: number | string): string {
  if (typeof id === "number") {
    return `#${id}`;
  }
  return `@${id}`;
}

console.log(formatId(42));
console.log(formatId("ada"));
