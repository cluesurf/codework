// Execute TypeScript source directly with zero build artifacts written to disk:
//   node source-interpretation.ts
export function greet(name: string): string {
  return `Hello, ${name}!`
}

console.log(greet('Ada'))
