export type IntList =
  | { readonly kind: "empty" }
  | { readonly kind: "cons"; readonly head: number; readonly tail: IntList };

export const empty: IntList = { kind: "empty" };

export function cons(head: number, tail: IntList): IntList {
  return { kind: "cons", head, tail };
}

export function sumList(list: IntList): number {
  if (list.kind === "empty") {
    return 0;
  }
  return list.head + sumList(list.tail);
}

console.log(sumList(cons(1, cons(2, cons(3, empty)))));
console.log(sumList(empty));
