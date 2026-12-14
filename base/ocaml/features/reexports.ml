module Math_internal = struct
  let clamp x low high = max low (min x high)
end

module Prelude = struct
  let clamp = Math_internal.clamp
end

let () =
  assert (Prelude.clamp 15 0 10 = 10);
  assert (Prelude.clamp (-2) 0 10 = 0);
  Printf.printf "%d, %d\n" (Prelude.clamp 15 0 10) (Prelude.clamp (-2) 0 10)
