type traffic_light = #red | #yellow | #green

-- Omitting any constructor causes a compile-time non-exhaustive match error.
def next_light (light: traffic_light) : traffic_light =
  match light
  case #red -> #green
  case #green -> #yellow
  case #yellow -> #red

entry main : (bool, bool, bool) =
  ( next_light #red == #green
  , next_light #green == #yellow
  , next_light #yellow == #red
  )
