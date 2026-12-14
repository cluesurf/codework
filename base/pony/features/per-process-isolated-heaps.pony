actor WorkerB
  let _out: OutStream
  new create(out: OutStream) => _out = out

  be receive(values: Array[I64] val) =>
    var sum: I64 = 0
    for v in values.values() do
      sum = sum + v
    end
    _out.print("WorkerB count=" + values.size().string() + " sum=" + sum.string())

actor WorkerA
  let _peer: WorkerB
  new create(peer: WorkerB) => _peer = peer

  be run() =>
    let message: Array[I64] val = recover val [as I64: 1; 2; 3] end
    _peer.receive(message)
    // Local allocations on WorkerA stay on WorkerA's private actor heap.
    let scratch = [as I64: 99; 100]
    scratch.clear()

actor Main
  new create(env: Env) =>
    WorkerA(WorkerB(env.out)).run()
