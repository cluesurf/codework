export interface JobInput {
  id: string
  timeoutMs: number
}

export interface JobResult {
  id: string
  status: 'ok' | 'http_error' | 'timeout'
  detail: number
}

export async function runJob(baseUrl: string, job: JobInput): Promise<JobResult> {
  const controller = new AbortController()
  const timer = setTimeout(() => controller.abort(), job.timeoutMs)
  try {
    const response = await fetch(`${baseUrl}/job/${encodeURIComponent(job.id)}`, {
      signal: controller.signal,
    })
    if (response.status !== 200) {
      await response.text().catch(() => '')
      return { id: job.id, status: 'http_error', detail: response.status }
    }
    const body = (await response.text()).trim()
    return { id: job.id, status: 'ok', detail: Number(body) }
  } catch {
    return { id: job.id, status: 'timeout', detail: 0 }
  } finally {
    clearTimeout(timer)
  }
}

export async function runJobs(
  baseUrl: string,
  jobs: JobInput[],
  concurrency: number,
): Promise<JobResult[]> {
  const results: JobResult[] = new Array(jobs.length)
  let nextIndex = 0
  const workerCount = Math.min(concurrency, Math.max(1, jobs.length))

  async function worker(): Promise<void> {
    while (true) {
      const idx = nextIndex++
      if (idx >= jobs.length) return
      results[idx] = await runJob(baseUrl, jobs[idx]!)
    }
  }

  await Promise.all(Array.from({ length: workerCount }, () => worker()))
  results.sort((a, b) => (a.id < b.id ? -1 : a.id > b.id ? 1 : 0))
  return results
}
