@module("node:fs") external readFileSync: (string, string) => string = "readFileSync"
@val @scope("process") external argv: array<string> = "argv"

let run = async () => {
  let baseUrl = argv->Array.get(2)->Option.getOrThrow
  let jobsFile = argv->Array.get(3)->Option.getOrThrow
  let concurrency = argv->Array.get(4)->Option.flatMap(Int.fromString)->Option.getOr(4)

  let jobs = []
  readFileSync(jobsFile, "utf8")
  ->String.split("\n")
  ->Array.forEach(rawLine => {
    let trimmed = String.trim(rawLine)
    if String.length(trimmed) > 0 && !(trimmed->String.startsWith("#")) {
      let parts = trimmed->String.splitByRegExp(%re("/\s+/"))->Array.filterMap(item => item)
      jobs->Array.push({
        Code.jobId: parts->Array.getUnsafe(0),
        timeoutMilliseconds: parts->Array.getUnsafe(1)->Int.fromString->Option.getOrThrow,
      })
    }
  })

  let results = await Code.runConcurrentJobs(baseUrl, jobs, concurrency)
  let completed = ref(0)
  let failed = ref(0)
  let checksum = ref(0)
  results->Array.forEach(entry =>
    switch entry.outcome {
    | Code.OkValue(value) =>
      Console.log(`${entry.jobId} ok ${Int.toString(value)}`)
      completed := completed.contents + 1
      checksum := checksum.contents + value
    | Code.HttpError(code) =>
      Console.log(`${entry.jobId} http_error ${Int.toString(code)}`)
      failed := failed.contents + 1
    | Code.Timeout =>
      Console.log(`${entry.jobId} timeout`)
      failed := failed.contents + 1
    }
  )
  Console.log(
    `completed ${Int.toString(completed.contents)} failed ${Int.toString(failed.contents)} checksum ${Int.toString(checksum.contents)}`,
  )
}

let _ = run()
