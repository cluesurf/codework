// Root package.json declares "workspaces": ["packages/math-lib", "packages/app-bin"]
// Build all workspace members with: tsc --build
export function add(a: number, b: number): number {
  return a + b
}

console.log(add(2, 3))
