primitive Lists
  fun first_or_default[T: Any val](items: Array[T] box, fallback: T): T =>
    try
      items(0)?
    else
      fallback
    end

actor Main
  new create(env: Env) =>
    let first_num = Lists.first_or_default[I64]([as I64: 10; 20], 0)
    let first_str = Lists.first_or_default[String](Array[String], "none")
    env.out.print(first_num.string()) // 10
    env.out.print(first_str)          // none
