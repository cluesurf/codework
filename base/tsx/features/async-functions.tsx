export async function fetchGreeting(name: string): Promise<string> {
  const resolvedName = await Promise.resolve(name);
  return `Hello, ${resolvedName}!`;
}

export async function runDemo(): Promise<void> {
  const greeting = await fetchGreeting("Ada");
  console.log(greeting);
}

void runDemo();
