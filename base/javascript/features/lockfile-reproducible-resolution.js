// package.json declares "helper-lib": "^1.0.0"; package-lock.json pins SHA-512 integrity.
// Rebuild deterministically with: npm ci
export function describeLock(packageName, version) {
  return `${packageName}@${version}`
}

console.log(describeLock('helper-lib', '1.0.4'))
