class Message
  let body: String

  new val create_val(body': String) =>
    body = body'

  new ref create_ref(body': String) =>
    body = body'

actor Receiver
  let _out: OutStream
  new create(out: OutStream) => _out = out

  be deliver(message: Message val) =>
    _out.print(message.body)

actor Main
  new create(env: Env) =>
    let receiver = Receiver(env.out)
    let shared: Message val = Message.create_val("ok")
    let local: Message ref = Message.create_ref("bad")
    receiver.deliver(shared)
    // receiver.deliver(local) // compile error: Message ref is not sendable
    env.out.print(local.body)
