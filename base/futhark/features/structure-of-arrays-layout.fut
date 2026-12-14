-- Futhark automatically compiles arrays of records into Structure-of-Arrays
-- (SoA) memory layout with separate contiguous buffers for x, y, and mass.
type particle = {x: f32, y: f32, mass: f32}

def shift_x [n] (particles: [n]particle) (delta: f32) : [n]particle =
  map (\p -> p with x = p.x + delta) particles

entry main : (f32, [4]f32) =
  let initial : [4]particle =
    [ {x = 1.0, y = 0.0, mass = 1.0}
    , {x = 2.0, y = 0.0, mass = 1.0}
    , {x = 3.0, y = 0.0, mass = 1.0}
    , {x = 4.0, y = 0.0, mass = 1.0}
    ]
  let shifted = shift_x initial 10.0
  let x_column = map (\p -> p.x) shifted
  in (shifted[2].x, x_column)
