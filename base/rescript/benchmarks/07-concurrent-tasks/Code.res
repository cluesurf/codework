type response = {
  status: int,
  text: unit => promise<string>,
}

type fetchOptions = {signal: unknown}

@val @scope("AbortSignal") external abortTimeout: int => unknown = "timeout"
@val external fetch: (string, fetchOptions) => promise<response> = "fetch"

type jobSpec = {
  jobId: string,
  timeoutMilliseconds: int,
}

type jobOutcome =
  | OkValue(int)
  | HttpError(int)
  | Timeout

type jobResult = {
  jobId: string,
  outcome: jobOutcome,
}

let runSingleJob = async (baseUrl: string, job: jobSpec): jobResult => {
  try {
    let response = await fetch(
      `${baseUrl}/job/${job.jobId}`,
      {signal: abortTimeout(job.timeoutMilliseconds)},
    )
    if response.status != 200 {
      {jobId: job.jobId, outcome: HttpError(response.status)}
    } else {
      let body = await response.text()
      switch body->String.trim->Int.fromString {
      | Some(value) => {jobId: job.jobId, outcome: OkValue(value)}
      | None => {jobId: job.jobId, outcome: HttpError(500)}
      }
    }
  } catch {
  | _ => {jobId: job.jobId, outcome: Timeout}
  }
}

let runConcurrentJobs = async (
  baseUrl: string,
  jobs: array<jobSpec>,
  concurrency: int,
): array<jobResult> => {
  let limit = concurrency < 1 ? 1 : concurrency
  let nextIndex = ref(0)
  let results = []

  let worker = async () => {
    while nextIndex.contents < Array.length(jobs) {
      let current = nextIndex.contents
      nextIndex := current + 1
      let result = await runSingleJob(baseUrl, jobs->Array.getUnsafe(current))
      results->Array.push(result)
    }
  }

  let workerCount = limit < Array.length(jobs) ? limit : Array.length(jobs)
  let handles = Array.fromInitializer(~length=workerCount, _ => worker())
  let _ = await Promise.all(handles)

  results->Array.sort((left, right) =>
    left.jobId < right.jobId ? -1.0 : left.jobId > right.jobId ? 1.0 : 0.0
  )
  results
}
