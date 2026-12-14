// Format deterministically with: npx prettier --write formatter.ts
export function greet(name: string): string {
  return `Hello, ${name}!`
}

console.log(greet('Ada'))
