import std/[os, strutils]
import ./code

proc main() =
  if paramCount() < 3:
    stderr.writeLine("Usage: test <base_url> <jobs_file> <concurrency>")
    quit(1)

  let baseUrl = paramStr(1)
  let jobsPath = paramStr(2)
  let concurrency = max(1, parseInt(paramStr(3)))

  var jobs: seq[JobSpec] = @[]
  for raw in readFile(jobsPath).splitLines():
    let line = raw.strip()
    if line.len == 0 or line.startsWith("#"):
      continue
    let parts = line.splitWhitespace()
    if parts.len >= 2:
      try:
        jobs.add(JobSpec(id: parts[0], timeoutMs: parseInt(parts[1])))
      except ValueError:
        discard

  let sortedResults = runAllJobs(baseUrl, jobs, concurrency)

  var completed: int64 = 0
  var failed: int64 = 0
  var checksum: int64 = 0
  var outBuf = newStringOfCap(1024)

  for entry in sortedResults:
    let id = entry[0]
    let res = entry[1]
    if res.kind == 0:
      inc completed
      checksum += res.detail
      outBuf.add(id & " ok " & $res.detail & "\n")
    elif res.kind == 1:
      inc failed
      outBuf.add(id & " http_error " & $res.detail & "\n")
    else:
      inc failed
      outBuf.add(id & " timeout\n")

  outBuf.add("completed " & $completed & " failed " & $failed & " checksum " & $checksum & "\n")
  stdout.write(outBuf)

main()
