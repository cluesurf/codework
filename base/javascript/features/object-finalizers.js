// Run with: node --expose-gc object-finalizers.js
const cleanupLog = []

const registry = new FinalizationRegistry((label) => {
  cleanupLog.push(label)
})

class ResourceHandle {
  constructor(name) {
    this.name = name
    registry.register(this, 'released')
  }
}

let handle = new ResourceHandle('file-descriptor')
handle = null

setTimeout(() => {
  globalThis.gc?.()
  setTimeout(() => {
    console.log(cleanupLog)
  }, 0)
}, 0)
