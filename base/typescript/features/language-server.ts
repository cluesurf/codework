// tsserver provides hover signature: function greet(name: string): string
// Go-to-definition jumps directly from the call site to the declaration below.
export function greet(name: string): string {
  return `Hello, ${name}!`
}

const message = greet('Ada')
console.log(message)
