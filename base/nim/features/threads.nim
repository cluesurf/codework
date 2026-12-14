# Compile with: nim c --threads:on threads.nim
import std/typedthreads

type
  SumTask = object
    values: seq[int]
    output: ptr int

proc sumWorker(task: SumTask) {.thread.} =
  var total = 0
  for value in task.values:
    total += value
  task.output[] = total

proc threadedSum(left, right: seq[int]): int =
  var leftTotal, rightTotal = 0
  var workers: array[2, Thread[SumTask]]
  createThread(workers[0], sumWorker, SumTask(values: left, output: addr leftTotal))
  createThread(workers[1], sumWorker, SumTask(values: right, output: addr rightTotal))
  joinThreads(workers)
  leftTotal + rightTotal

echo threadedSum(@[1, 2, 3], @[4, 5, 6])
