class Node {
  constructor(value) {
    this.value = value
  }

  equals(other) {
    return other instanceof Node && this.value === other.value
  }
}

const first = new Node(1)
const second = new Node(1)
const same = first

console.log(first.equals(second), first === second, Object.is(first, second))
console.log(first.equals(same), first === same, Object.is(first, same))
