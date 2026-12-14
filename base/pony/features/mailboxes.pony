actor MailboxWorker
  let _out: OutStream
  let _received: Array[I64] = Array[I64]

  new create(out: OutStream) =>
    _out = out

  be push(label: String, value: I64) =>
    _received.push(value)
    if _received.size() == 3 then
      for entry in _received.values() do
        _out.print(entry.string())
      end
    end

actor Main
  new create(env: Env) =>
    let worker = MailboxWorker(env.out)
    worker.push("first", 1)
    worker.push("second", 2)
    worker.push("third", 3)
