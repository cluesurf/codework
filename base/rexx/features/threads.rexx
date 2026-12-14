/* ooREXX spawns concurrent threads with ~start and joins via ~result */
worker_a = .SumWorker~new
worker_b = .SumWorker~new

thread_a = worker_a~start("COMPUTE", .array~of(1, 2, 3))
thread_b = worker_b~start("COMPUTE", .array~of(4, 5, 6))

total = thread_a~result + thread_b~result
say total
exit 0

::class SumWorker
::method compute unguarded
  use strict arg numbers
  partial = 0
  do item over numbers
    partial = partial + item
  end
  return partial
