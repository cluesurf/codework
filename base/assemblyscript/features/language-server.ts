// Configure tsconfig.json with `"extends": "assemblyscript/std/assembly.json"` so
// tsserver provides hover signatures and go-to-definition for AssemblyScript types.
export function greet(name: string): string {
  return `Hello, ${name}!`;
}

const message: string = greet("Ada");
assert(message == "Hello, Ada!");
