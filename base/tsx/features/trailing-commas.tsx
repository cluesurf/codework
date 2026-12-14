export const colors: readonly string[] = [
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

console.log(colors.length);
console.log(joinTwo("red", "blue",));
