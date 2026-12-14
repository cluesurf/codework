import { Worker } from 'node:worker_threads'

const shared = new SharedArrayBuffer(2 * Int32Array.BYTES_PER_ELEMENT)
const view = new Int32Array(shared)

const producerCode = `
  const { workerData } = require('node:worker_threads')
  const cells = new Int32Array(workerData)
  Atomics.store(cells, 0, 42)
  Atomics.store(cells, 1, 1)
`

const producer = new Worker(producerCode, { eval: true, workerData: shared })
const producerDone = new Promise((resolve, reject) => {
  producer.once('exit', resolve)
  producer.once('error', reject)
})

while (Atomics.load(view, 1) === 0) {
  // Wait until the producer publishes ready = 1.
}

const observedPayload = Atomics.load(view, 0)
await producerDone
console.log(observedPayload)
