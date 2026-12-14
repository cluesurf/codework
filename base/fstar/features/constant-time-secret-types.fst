module ConstantTimeSecretTypes

open Lib.IntTypes

// `uint32` in HACL*'s `Lib.IntTypes` is an abstract `SEC` integer:
// branching on it (`if cond = u32 0 then a else b`) fails typechecking.
let ct_select (mask : uint32) (a b : uint32) : uint32 =
  (mask &. a) |. (lognot mask &. b)

let select_first : uint32 =
  ct_select (ones U32 SEC) (secret (u32 10)) (secret (u32 20))
