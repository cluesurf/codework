async function resolveGreeting(name: string): Promise<string> {
  return Promise.resolve(`Hello, ${name}!`);
}

export async function fetchGreeting(name: string): Promise<string> {
  const message: string = await resolveGreeting(name);
  return message;
}

async function main(): Promise<void> {
  console.log(await fetchGreeting("Ada"));
}

main();
