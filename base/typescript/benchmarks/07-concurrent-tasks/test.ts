import fs from 'node:fs'
import { runJobs } from './code.ts'
import type { JobInput } from './code.ts'

const rawBaseUrl = process.argv[2]
const jobsPath = process.argv[3]
const concurrency = Math.max(1, Number(process.argv[4] ?? '4'))

if (!rawBaseUrl || !jobsPath) {
  console.error('Usage: test.ts <base_url> <jobs_file> <concurrency>')
  process.exit(1)
}

const baseUrl = rawBaseUrl.replace(/\/+$/, '')

const jobs: JobInput[] = []
for (const raw of fs.readFileSync(jobsPath, 'utf8').split(/\r?\n/)) {
  const line = raw.trim()
  if (!line || line.startsWith('#')) continue
  const [id, timeoutRaw] = line.split(/\s+/)
  if (id && timeoutRaw) jobs.push({ id, timeoutMs: Number(timeoutRaw) })
}

async function main(): Promise<void> {
  const results = await runJobs(baseUrl, jobs, concurrency)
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
