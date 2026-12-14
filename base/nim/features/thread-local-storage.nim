# Compile with: nim c --threads:on thread_local_storage.nim
import std/typedthreads

var counter {.threadvar.}: int

type WorkerArgs = object
  steps: int
  finalCount: ptr int

proc worker(args: WorkerArgs) {.thread.} =
  for _ in 0 ..< args.steps:
    inc counter
  args.finalCount[] = counter

var countA, countB = 0
var threadA, threadB: Thread[WorkerArgs]
createThread(threadA, worker, WorkerArgs(steps: 3, finalCount: addr countA))
createThread(threadB, worker, WorkerArgs(steps: 7, finalCount: addr countB))
joinThread(threadA)
joinThread(threadB)
echo countA, " ", countB, " ", counter
