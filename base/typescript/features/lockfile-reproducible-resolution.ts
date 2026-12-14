// package.json pins "helper-lib": "^1.0.0" and package-lock.json locks SHA-512 integrity.
// Rebuild deterministically with: npm ci (or pnpm install --frozen-lockfile)
export function describeLock(packageName: string, version: string): string {
  return `${packageName}@${version}`
}

console.log(describeLock('helper-lib', '1.0.4'))
