val letter : char = #"A"
val letterCode : int = Char.ord letter

(* Standard ML char is 8-bit; HOL4's UTF8 module decodes multi-byte scalars. *)
val omegaText : string = "Ω"
val ((_, omegaCode), _) = valOf (UTF8.getChar omegaText)

val checked = (letterCode = 65) andalso (omegaCode = 937)
