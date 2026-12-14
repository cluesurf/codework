class val Container[T: Any val = String]
  let value: T

  new val create(value': T) =>
    value = value'

actor Main
  new create(env: Env) =>
    let text_box = Container("ready")
    let int_box = Container[I64](42)
    env.out.print(text_box.value)          // ready
    env.out.print(int_box.value.string())  // 42
