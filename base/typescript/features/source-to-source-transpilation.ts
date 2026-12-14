// Transpile with: tsc source-to-source-transpilation.ts -> emits readable .js
export function greet(name: string): string {
  return `Hello, ${name}!`
}

console.log(greet('Ada'))
