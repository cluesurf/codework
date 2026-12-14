export function findCity(code: string): string | null {
  return code == "BKY" ? "Berkeley" : null;
}

export function cityOrUnknown(code: string): string {
  const city = findCity(code);
  return city !== null ? city : "unknown";
}

assert(cityOrUnknown("BKY") == "Berkeley");
assert(cityOrUnknown("ZZZ") == "unknown");
