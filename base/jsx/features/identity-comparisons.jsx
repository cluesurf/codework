export class Node {
  constructor(value) {
    this.value = value
  }

  equals(other) {
    return other instanceof Node && this.value === other.value
  }
}

export function isSameIdentity(left, right) {
  return Object.is(left, right)
}

const first = new Node(1)
const second = new Node(1)
const same = first
export const checks = {
  structurallyEqual: first.equals(second),
  sameAlias: isSameIdentity(first, same),
  distinctInstances: isSameIdentity(first, second),
}
