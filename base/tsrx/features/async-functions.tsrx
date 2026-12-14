export async function fetchGreeting(name: string): Promise<string> {
  const resolvedName = await Promise.resolve(name)
  return `Hello, ${resolvedName}!`
}

async function run(): Promise<void> {
  const greeting = await fetchGreeting('Ada')
  console.log(greeting)
}

void run()
