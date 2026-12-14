// Run with: node --expose-gc weak-references.js
class Node {
  constructor(label) {
    this.label = label
  }
}

let strongNode = new Node('cache')
const weakNode = new WeakRef(strongNode)

console.log(weakNode.deref()?.label)
strongNode = null

setTimeout(() => {
  globalThis.gc?.()
  console.log(weakNode.deref() ?? null)
}, 0)
