class val Rectangle
  let width: I64
  let height: I64
  let area: I64

  new val create(width': I64, height': I64) ? =>
    if (width' <= 0) or (height' <= 0) then
      error
    end
    width = width'
    height = height'
    area = width' * height'

actor Main
  new create(env: Env) =>
    try
      let rect = Rectangle(3, 6)?
      env.out.print(rect.area.string()) // 18
    end
    let invalid = try Rectangle(-1, 4)?; true else false end
    env.out.print(invalid.string()) // false
