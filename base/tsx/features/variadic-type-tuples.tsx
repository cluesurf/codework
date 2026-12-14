export function prepend<Head, Tail extends readonly unknown[]>(
  head: Head,
  tail: readonly [...Tail],
): [Head, ...Tail] {
  return [head, ...tail];
}

const tail: [string, boolean] = ["a", true];
export const combined: [number, string, boolean] = prepend(1, tail);

console.log(combined);
