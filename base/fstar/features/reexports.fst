module Prelude

// Re-export `clamp` from internal module `MathInternal` through the `Prelude` facade
// so callers import only `Prelude` and never reference `MathInternal`.
include MathInternal

let clamped_high : int = clamp 15 0 10
let clamped_low : int = clamp (-2) 0 10
