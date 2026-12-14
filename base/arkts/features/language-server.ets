// The official ArkTS language server reports hover signature:
// function greet(name: string): string
// Go-to-definition resolves the call site directly to the declaration below.

export function greet(name: string): string {
  return `Hello, ${name}!`;
}

const message: string = greet("Ada");
console.log(message);
