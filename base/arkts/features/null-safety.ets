export function findCity(code: string): string | null {
  return code === "BKY" ? "Berkeley" : null;
}

export function cityOrUnknown(code: string): string {
  const city: string | null = findCity(code);
  return city !== null ? city : "unknown";
}

console.log(cityOrUnknown("BKY"));
console.log(cityOrUnknown("ZZZ"));
