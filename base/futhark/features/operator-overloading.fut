module vec2 = {
  type t = {x: f64, y: f64}

  def make (x: f64) (y: f64) : t =
    {x, y}

  def (+) (a: t) (b: t) : t =
    {x = f64.(a.x + b.x), y = f64.(a.y + b.y)}
}

entry main : vec2.t =
  let a = vec2.make 1.0 2.0
  let b = vec2.make 3.0 4.0
  in vec2.(a + b)
