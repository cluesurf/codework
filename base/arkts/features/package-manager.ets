// oh-package.json5 manifest:
// { "name": "hello-demo", "version": "1.0.0", "main": "src/main/ets/Index.ets" }
// Resolve and build with: ohpm install && hvigorw assembleHap

export function greet(name: string): string {
  return `Hello, ${name}!`;
}

console.log(greet("hello-demo"));
