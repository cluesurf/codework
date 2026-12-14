class val Vec2
  let x: I64
  let y: I64

  new val create(x': I64, y': I64) =>
    x = x'
    y = y'

  fun box add(that: Vec2 box): Vec2 =>
    Vec2(x + that.x, y + that.y)

actor Main
  new create(env: Env) =>
    let sum = Vec2(1, 2) + Vec2(3, 4)
    env.out.print(sum.x.string() + ", " + sum.y.string()) // 4, 6
