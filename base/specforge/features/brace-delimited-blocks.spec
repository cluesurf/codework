spec "clamp-bounds" {
  version "0.1.0"
}

use "@specforge/software"

type bounded_int "Integer value subject to [low, high] bounds" {
  status verified
}

behavior clamp "Clamp value inside inclusive [low, high] bounds" {
  status   verified
  contract "Returns low when value < low, high when value > high, else value"
  types    [bounded_int]

  verify unit "clamp(15, 0, 10) returns 10 and clamp(-3, 0, 10) returns 0"
}
