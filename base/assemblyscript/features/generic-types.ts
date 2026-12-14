export function firstOrDefault<T>(items: Array<T>, fallback: T): T {
  return items.length > 0 ? items[0] : fallback;
}

const firstNumber: i32 = firstOrDefault<i32>([10, 20], 0);
const firstWord: string = firstOrDefault<string>([], "none");
assert(firstNumber == 10);
assert(firstWord == "none");
