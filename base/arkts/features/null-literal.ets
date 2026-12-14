let nickname: string | null = null;

export function displayName(value: string | null): string {
  return value === null ? "guest" : value;
}

console.log(displayName(nickname));
nickname = "Ada";
console.log(displayName(nickname));
