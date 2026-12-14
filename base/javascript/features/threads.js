import { Worker } from 'node:worker_threads'

const workerCode = `
  const { workerData } = require('node:worker_threads')
  const slots = new Int32Array(workerData.shared)
  slots[workerData.slot] = workerData.values.reduce((sum, n) => sum + n, 0)
`

function spawnSum(shared, slot, values) {
  return new Promise((resolve, reject) => {
    const worker = new Worker(workerCode, {
      eval: true,
      workerData: { shared, slot, values },
    })
    worker.once('exit', resolve)
    worker.once('error', reject)
  })
}

async function threadedSum(left, right) {
  const shared = new SharedArrayBuffer(2 * Int32Array.BYTES_PER_ELEMENT)
  const slots = new Int32Array(shared)
  await Promise.all([spawnSum(shared, 0, left), spawnSum(shared, 1, right)])
  return slots[0] + slots[1]
}

console.log(await threadedSum([1, 2, 3], [4, 5, 6]))
