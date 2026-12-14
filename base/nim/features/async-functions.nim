import std/asyncdispatch

proc loadSuffix(): Future[string] {.async.} =
  await sleepAsync(1)
  return "!"

proc fetchGreeting(name: string): Future[string] {.async.} =
  let suffix = await loadSuffix()
  return "Hello, " & name & suffix

echo waitFor fetchGreeting("Ada")
