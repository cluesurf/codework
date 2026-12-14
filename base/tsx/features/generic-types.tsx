// In TSX, generic arrow functions need a trailing comma (`<T,>`) to disambiguate from JSX tags.
export const firstOrDefault = <T,>(items: readonly T[], fallback: T): T =>
  items.length > 0 ? items[0]! : fallback;

const firstNumber = firstOrDefault([10, 20], 0);
const firstLabel = firstOrDefault<string>([], "none");

console.log(firstNumber, firstLabel);
