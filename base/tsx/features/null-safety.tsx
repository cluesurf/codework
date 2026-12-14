export function findCity(code: string): string | undefined {
  return code === "BKY" ? "Berkeley" : undefined;
}

export function cityOrUnknown(code: string): string {
  return findCity(code) ?? "unknown";
}

export function CityLabel({ code }: { code: string }) {
  return <span>{cityOrUnknown(code)}</span>;
}

console.log(cityOrUnknown("BKY"));
console.log(cityOrUnknown("ZZZ"));
