export const greeting: string = "Hello, \"world\"\n";

export function verifyGreeting(): bool {
  return greeting.length == 15 && greeting.charCodeAt(14) == 10;
}

assert(verifyGreeting());
