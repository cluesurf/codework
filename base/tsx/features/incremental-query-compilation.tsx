// Build with: tsc --incremental --jsx react-jsx (persists .tsbuildinfo query graph).
// Editing only `moduleB` reuses cached checks for `moduleA` and recompiles `moduleB`.
export function moduleA(value: number): number {
  return value + 1;
}

export function moduleB(value: number): number {
  return moduleA(value) * 2;
}

export function ResultView({ input }: { input: number }) {
  return <output>{moduleB(input)}</output>;
}

console.log(moduleB(4));
