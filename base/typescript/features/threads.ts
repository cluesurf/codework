import { Worker } from 'node:worker_threads'

const WORKER_SCRIPT = `
  const { parentPort, workerData } = require('node:worker_threads')
  const partial = workerData.reduce((sum, value) => sum + value, 0)
  parentPort.postMessage(partial)
`

function spawnSumWorker(numbers: readonly number[]): Promise<number> {
  return new Promise((resolve, reject) => {
    const worker = new Worker(WORKER_SCRIPT, { eval: true, workerData: numbers })
    worker.once('message', (partial: number) => resolve(partial))
    worker.once('error', reject)
  })
}

export async function threadedSum(
  left: readonly number[],
  right: readonly number[],
): Promise<number> {
  const slots: [number, number] = [0, 0]
  const [leftTotal, rightTotal] = await Promise.all([
    spawnSumWorker(left),
    spawnSumWorker(right),
  ])
  slots[0] = leftTotal
  slots[1] = rightTotal
  return slots[0] + slots[1]
}

void threadedSum([1, 2, 3], [4, 5, 6]).then(total => console.log(total))
