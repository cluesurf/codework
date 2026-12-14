export class CacheNode {
  constructor(readonly label: string) {}
}

export function inspectWeakReference(): [string | undefined, boolean] {
  let strongNode: CacheNode | null = new CacheNode('cache')
  const weakNode = new WeakRef(strongNode)

  const whileAlive = weakNode.deref()?.label
  strongNode = null

  const upgraded = weakNode.deref()
  return [whileAlive, upgraded === undefined]
}

console.log(inspectWeakReference())
