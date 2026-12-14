async function resolveName(name: string): Promise<string> {
  return name
}

async function fetchGreeting(name: string): Promise<string> {
  const resolved = await resolveName(name)
  return `Hello, ${resolved}!`
}

void fetchGreeting('Ada').then(message => console.log(message))
