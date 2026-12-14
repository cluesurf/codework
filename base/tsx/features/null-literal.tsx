export const nickname: string | null = null;

export function displayName(value: string | null): string {
  if (value === null) {
    return "guest";
  }
  return value;
}

console.log(displayName(nickname));
console.log(displayName("Ada"));
console.log(displayName(""));
