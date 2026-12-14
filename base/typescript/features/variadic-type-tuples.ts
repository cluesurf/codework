function prepend<Head, Tail extends readonly unknown[]>(
  head: Head,
  tail: readonly [...Tail],
): [Head, ...Tail] {
  return [head, ...tail]
}

const combined: [number, string, boolean] = prepend(1, ['a', true] as const)
console.log(combined)
