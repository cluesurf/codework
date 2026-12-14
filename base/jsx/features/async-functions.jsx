export async function fetchGreeting(name) {
  const resolved = await Promise.resolve(name)
  return `Hello, ${resolved}!`
}
