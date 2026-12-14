export const greeting = "Hello, \"world\"\n";

export function inspectGreeting(): { text: string; length: number; endsWithNewline: boolean } {
  return {
    text: greeting,
    length: greeting.length,
    endsWithNewline: greeting.endsWith("\n"),
  };
}

console.log(inspectGreeting());
