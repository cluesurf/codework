type Point2D is (F64, F64)

primitive Geometry
  fun manhattan(point: Point2D): F64 =>
    point._1.abs() + point._2.abs()

actor Main
  new create(env: Env) =>
    let distance: F64 = Geometry.manhattan((3.0, 4.0))
    env.out.print(distance.string()) // 7
