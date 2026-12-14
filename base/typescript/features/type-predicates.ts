interface User {
  name: string
}

function isUser(value: unknown): value is User {
  return typeof value === 'object' && value !== null && 'name' in value && typeof (value as User).name === 'string'
}

function greetMaybe(value: unknown): string {
  return isUser(value) ? `Hello ${value.name}` : 'guest'
}

console.log(greetMaybe({ name: 'Ada' }))
console.log(greetMaybe(42))
