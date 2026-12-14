primitive LexicalDemo
  fun invoke_with_local(add_base: {(I64): I64} val): I64 =>
    let base: I64 = 100
    add_base(5)

actor Main
  new create(env: Env) =>
    let base: I64 = 10
    let add_base = {(x: I64)(base): I64 => x + base } val
    let result = LexicalDemo.invoke_with_local(add_base)
    env.out.print(result.string()) // 15
