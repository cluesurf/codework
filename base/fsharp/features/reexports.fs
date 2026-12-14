module internal MathInternal =
    let clamp value low high =
        max low (min high value)

module Prelude =
    let clamp = MathInternal.clamp

open Prelude

printfn "%d" (clamp 15 0 10)
printfn "%d" (clamp -2 0 10)
