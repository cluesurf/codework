async function resolveName(name) {
  return name
}

async function fetchGreeting(name) {
  const resolved = await resolveName(name)
  return `Hello, ${resolved}!`
}

fetchGreeting('Ada').then(message => console.log(message))
