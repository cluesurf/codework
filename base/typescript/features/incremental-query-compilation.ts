// Compile with: tsc --incremental (persists .tsbuildinfo query graph)
// Editing moduleB invalidates only moduleB while reusing cached checks for moduleA.
export function moduleA(value: number): number {
  return value + 1
}

export function moduleB(value: number): number {
  return moduleA(value) * 2
}

console.log(moduleB(4))
