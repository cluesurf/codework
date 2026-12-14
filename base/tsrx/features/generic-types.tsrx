export function firstOrDefault<T>(items: readonly T[], fallback: T): T {
  return items.length > 0 ? items[0] : fallback
}

console.log(firstOrDefault([10, 20], 0))
console.log(firstOrDefault([], 'none'))
