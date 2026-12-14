export const colors: Array<string> = [
  "red",
  "green",
  "blue",
];

export function joinTwo(
  first: string,
  second: string,
): string {
  return `${first}-${second}`;
}

assert(colors.length == 3);
assert(joinTwo("red", "blue",) == "red-blue");
