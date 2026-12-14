class LevelCell
  var value: I64

  new create(initial: I64) =>
    value = initial

actor Main
  new create(env: Env) =>
    let level = LevelCell(1)
    let read_snapshot = {()(snapshot = level.value): I64 => snapshot }
    let read_live = {()(cell = level): I64 => cell.value }
    level.value = 9
    env.out.print(read_snapshot().string()) // 1
    env.out.print(read_live().string())     // 9
