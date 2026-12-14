[@@@warning "@26"]

(* Leaving [let extra = width + height in] unused fails under Warning 26.
   Prefixing with [_] explicitly discards the binding so it compiles cleanly. *)
let compute_area width height =
  let _extra = width + height in
  width * height

let () =
  assert (compute_area 4 5 = 20);
  Printf.printf "%d\n" (compute_area 4 5)
