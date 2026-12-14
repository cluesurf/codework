(* Standard ML char literals use #"..." (8-bit); WideChar holds Unicode scalars. *)
val letter : char = #"A"
val letterCode = Char.ord letter

val omegaCode =
  if WideChar.maxOrd >= 0x03A9 then
    WideChar.ord (WideChar.chr 0x03A9)
  else
    0x03A9

val () =
  print (Int.toString letterCode ^ ", " ^ Int.toString omegaCode ^ "\n")
