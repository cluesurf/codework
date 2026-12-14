import fs from 'node:fs'

interface JobInput {
  id: string
  timeoutMs: number
}

interface JobResult {
  id: string
  status: 'ok' | 'http_error' | 'timeout'
  detail: number
}

const baseUrl = process.argv[2]
const jobsPath = process.argv[3]
const concurrency = Math.max(1, Number(process.argv[4] ?? '4'))

if (!baseUrl || !jobsPath) {
  console.error('Usage: main.ts <base_url> <jobs_file> <concurrency>')
  process.exit(1)
}

const jobs: JobInput[] = []
for (const raw of fs.readFileSync(jobsPath, 'utf8').split(/\r?\n/)) {
  const line = raw.trim()
  if (!line || line.startsWith('#')) continue
  const [id, timeoutRaw] = line.split(/\s+/)
  if (id && timeoutRaw) jobs.push({ id, timeoutMs: Number(timeoutRaw) })
}

async function runJob(job: JobInput): Promise<JobResult> {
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

async function main(): Promise<void> {
  const results: JobResult[] = new Array(jobs.length)
  let nextIndex = 0
  const workerCount = Math.min(concurrency, Math.max(1, jobs.length))

  async function worker(): Promise<void> {
    while (true) {
      const idx = nextIndex++
      if (idx >= jobs.length) return
      results[idx] = await runJob(jobs[idx]!)
    }
  }

  await Promise.all(Array.from({ length: workerCount }, () => worker()))

  results.sort((a, b) => (a.id < b.id ? -1 : a.id > b.id ? 1 : 0))
  let completed = 0
  let failed = 0
  let checksum = 0
  const lines: string[] = []

  for (const res of results) {
    if (res.status === 'ok') {
      completed++
      checksum += res.detail
      lines.push(`${res.id} ok ${res.detail}`)
    } else if (res.status === 'http_error') {
      failed++
      lines.push(`${res.id} http_error ${res.detail}`)
    } else {
      failed++
      lines.push(`${res.id} timeout`)
    }
  }

  lines.push(`completed ${completed} failed ${failed} checksum ${checksum}`)
  console.log(lines.join('\n'))
}

void main()
