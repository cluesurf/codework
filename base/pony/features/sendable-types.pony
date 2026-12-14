class val JobPacket
  let id: U64
  new val create(id': U64) => id = id'

class ref UnsafeCursor
  var offset: USize = 0

actor BackgroundWorker
  let _out: OutStream
  new create(out: OutStream) => _out = out

  be run(packet: JobPacket) =>
    _out.print(packet.id.string()) // 7

actor Main
  new create(env: Env) =>
    let worker = BackgroundWorker(env.out)
    let packet = JobPacket(7)
    let cursor = UnsafeCursor
    worker.run(packet)
    // Sending `cursor` (ref) to an actor behavior is rejected at compile time.
    cursor.offset = 1
