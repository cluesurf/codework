export const cleanupLog: string[] = []

const registry = new FinalizationRegistry<string>(label => {
  cleanupLog.push(label)
})

export class ResourceHandle {
  constructor(readonly id: string) {
    registry.register(this, 'released')
  }
}

export function allocateAndDrop(): void {
  let handle: ResourceHandle | null = new ResourceHandle('file-1')
  handle = null
  const runtime = globalThis as { gc?: () => void }
  runtime.gc?.()
  void handle
}

allocateAndDrop()
console.log(cleanupLog)
