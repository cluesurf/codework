// package.json manifest: { "name": "hello-demo", "version": "1.0.0", "scripts": { "build": "tsc" } }
// Build with: npm run build (or pnpm build)
export function greet(name: string): string {
  return `Hello, ${name}!`
}

console.log(greet('hello-demo'))
