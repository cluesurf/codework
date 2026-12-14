export function displayName(nickname: string | null): string {
  return nickname !== null ? nickname : "guest";
}

let nickname: string | null = null;
assert(displayName(nickname) == "guest");

nickname = "Ada";
assert(displayName(nickname) == "Ada");
