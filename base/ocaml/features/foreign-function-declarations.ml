(* Declare an external binding directly against libc's [abs] symbol. *)
external c_abs : (int32 [@unboxed]) -> (int32 [@unboxed]) = "caml_c_abs" "abs"
  [@@noalloc]

let abs_values () = (c_abs (-42l), c_abs 17l)
