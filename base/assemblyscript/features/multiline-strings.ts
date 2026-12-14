export const address: string = `Line 1
Line 2`;

export function countLines(): i32 {
  const lines = address.split("\n");
  return lines.length;
}

assert(countLines() == 2);
