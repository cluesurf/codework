class val Point
  let x: I64
  let y: I64

  new val create(x': I64, y': I64) =>
    x = x'
    y = y'

  fun coords(): (I64, I64) =>
    (x, y)

actor Main
  new create(env: Env) =>
    let point = Point(3, 4)
    (let x, let y) = point.coords()
    (let name, let score) = ("Ada", I64(42))
    env.out.print(x.string() + "," + y.string())
    env.out.print(name + "=" + score.string())
