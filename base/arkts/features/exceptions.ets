export function parsePositive(text: string): number {
  const parsed: number = Number(text);
  if (Number.isNaN(parsed) || parsed <= 0) {
    throw new Error(`Expected positive integer, received "${text}"`);
  }
  return parsed;
}

export function safePositive(text: string): number {
  try {
    return parsePositive(text);
  } catch (_error) {
    return 0;
  }
}

console.log(safePositive("12"));
console.log(safePositive("-4"));
