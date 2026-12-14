/**
 * Controlled local HTTP server for benchmark 07 (concurrent-tasks).
 * Tracks real simultaneous in-flight concurrency so the validator can verify
 * both bounded concurrency (<= limit) and genuine overlap (>= 2 when limit >= 2).
 */

import http from 'node:http'
import type { JobSpec } from './generate.ts'

export interface ServerMetrics {
  totalRequests: number
  maxInFlight: number
  hitsByJob: Record<string, number>
}

export interface JobServerHandle {
  baseUrl: string
  metrics: () => ServerMetrics
  resetMetrics: () => void
  close: () => Promise<void>
}

export async function startJobServer(specs: readonly JobSpec[]): Promise<JobServerHandle> {
  const byId = new Map<string, JobSpec>()
  for (const spec of specs) byId.set(spec.id, spec)

  let currentInFlight = 0
  let maxInFlight = 0
  let totalRequests = 0
  const hitsByJob: Record<string, number> = {}
  const activeTimers = new Set<ReturnType<typeof setTimeout>>()

  const server = http.createServer((req, res) => {
    const urlPath = (req.url ?? '/').split('?')[0]!
    if (urlPath === '/metrics') {
      res.writeHead(200, { 'content-type': 'application/json', connection: 'close' })
      res.end(JSON.stringify({ totalRequests, maxInFlight, hitsByJob }))
      return
    }

    const match = /^\/job\/([^/]+)$/.exec(urlPath)
    if (!match) {
      res.writeHead(404, { 'content-type': 'text/plain', connection: 'close' })
      res.end('not found\n')
      return
    }

    const jobId = decodeURIComponent(match[1]!)
    const spec = byId.get(jobId)
    if (!spec) {
      res.writeHead(404, { 'content-type': 'text/plain', connection: 'close' })
      res.end('unknown job\n')
      return
    }

    totalRequests++
    hitsByJob[jobId] = (hitsByJob[jobId] ?? 0) + 1
    currentInFlight++
    if (currentInFlight > maxInFlight) maxInFlight = currentInFlight

    let released = false
    const release = () => {
      if (!released) {
        released = true
        currentInFlight = Math.max(0, currentInFlight - 1)
      }
    }

    const timer = setTimeout(() => {
      activeTimers.delete(timer)
      if (!res.writableEnded && !res.destroyed) {
        if (spec.status === 200) {
          res.writeHead(200, { 'content-type': 'text/plain', connection: 'close' })
          res.end(`${spec.value}\n`)
        } else {
          res.writeHead(spec.status, { 'content-type': 'text/plain', connection: 'close' })
          res.end('failed\n')
        }
      }
      release()
    }, spec.delayMs)

    activeTimers.add(timer)

    req.on('close', () => {
      if (!res.writableEnded) {
        clearTimeout(timer)
        activeTimers.delete(timer)
        release()
      }
    })
  })

  await new Promise<void>((resolve, reject) => {
    server.once('error', reject)
    server.listen(0, '127.0.0.1', () => resolve())
  })

  const address = server.address()
  if (!address || typeof address === 'string') {
    throw new Error('Failed to obtain local TCP port for job server')
  }

  return {
    baseUrl: `http://127.0.0.1:${address.port}`,
    metrics: () => ({
      totalRequests,
      maxInFlight,
      hitsByJob: { ...hitsByJob },
    }),
    resetMetrics: () => {
      currentInFlight = 0
      maxInFlight = 0
      totalRequests = 0
      for (const key of Object.keys(hitsByJob)) delete hitsByJob[key]
    },
    close: async () => {
      for (const timer of activeTimers) clearTimeout(timer)
      activeTimers.clear()
      server.closeAllConnections?.()
      await new Promise<void>(resolve => server.close(() => resolve()))
    },
  }
}
