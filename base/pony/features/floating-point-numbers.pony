primitive Circles
  fun circle_area(radius: F64): F64 =>
    (3.141592653589793 * radius) * radius

actor Main
  new create(env: Env) =>
    let area: F64 = Circles.circle_area(2.5)
    let inf: F64 = F64(1.0) / 0.0
    let nan: F64 = F64(0.0) / 0.0
    env.out.print(area.string())           // 19.634954084936208
    env.out.print(inf.infinite().string()) // true
    env.out.print(nan.nan().string())      // true
    env.out.print((nan != nan).string())   // true
