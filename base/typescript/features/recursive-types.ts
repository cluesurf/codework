type IntList =
  | { kind: 'empty' }
  | { kind: 'cons'; head: number; tail: IntList }

function sumList(list: IntList): number {
  return list.kind === 'empty' ? 0 : list.head + sumList(list.tail)
}

const list: IntList = {
  kind: 'cons',
  head: 1,
  tail: { kind: 'cons', head: 2, tail: { kind: 'cons', head: 3, tail: { kind: 'empty' } } },
}
console.log(sumList(list))
