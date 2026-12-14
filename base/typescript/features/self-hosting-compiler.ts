// TypeScript's compiler (tsc) is written in TypeScript and bootstraps itself:
// stage1 tsc compiles src/ -> stage2 tsc; stage2 compiles src/ -> stage3 (byte-identical)
export function greet(name: string): string {
  return `Hello, ${name}!`
}

console.log(greet('Ada'))
