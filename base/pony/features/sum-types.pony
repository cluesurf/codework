class val Circle
  let radius: F64
  new val create(radius': F64) => radius = radius'

class val Rectangle
  let width: F64
  let height: F64
  new val create(width': F64, height': F64) =>
    width = width'
    height = height'

type Shape is (Circle | Rectangle)

primitive Shapes
  fun area(shape: Shape): F64 =>
    match shape
    | let c: Circle => (3.141592653589793 * c.radius) * c.radius
    | let r: Rectangle => r.width * r.height
    end

actor Main
  new create(env: Env) =>
    env.out.print(Shapes.area(Circle(2.0)).string())        // 12.56637
    env.out.print(Shapes.area(Rectangle(3.0, 4.0)).string()) // 12
