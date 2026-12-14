class Buffer
  let _text: String ref

  new iso create(initial: String) =>
    _text = initial.clone()

  fun ref append(suffix: String) =>
    _text.append(suffix)

  fun box string(): String =>
    _text.clone()

actor Worker
  let _out: OutStream
  new create(out: OutStream) => _out = out

  be process(buffer: Buffer iso) =>
    buffer.append("!")
    _out.print(buffer.string()) // hello!

actor Main
  new create(env: Env) =>
    let buffer: Buffer iso = Buffer("hello")
    let worker = Worker(env.out)
    worker.process(consume buffer)
    // env.out.print(buffer.string()) // compile error: can't use consumed local
