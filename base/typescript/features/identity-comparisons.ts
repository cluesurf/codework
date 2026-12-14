export class ValueNode {
  constructor(readonly value: number) {}

  equals(other: ValueNode): boolean {
    return this.value === other.value
  }
}

export function isSameIdentity(left: ValueNode, right: ValueNode): boolean {
  return Object.is(left, right)
}

const first = new ValueNode(1)
const second = new ValueNode(1)
const same = first

console.log(first.equals(second), isSameIdentity(first, second))
console.log(first.equals(same), isSameIdentity(first, same))
