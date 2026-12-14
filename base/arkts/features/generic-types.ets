export function firstOrDefault<T>(items: T[], fallback: T): T {
  return items.length > 0 ? items[0] : fallback;
}

console.log(firstOrDefault<number>([10, 20], 0));
console.log(firstOrDefault<string>([], "none"));
