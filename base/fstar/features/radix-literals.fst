module RadixLiterals

let binary_forty_two : int = 0b101010
let octal_forty_two : int = 0o52
let hex_forty_two : int = 0x2A

let verify_radices () : Lemma
  (binary_forty_two == 42 /\
   octal_forty_two == 42 /\
   hex_forty_two == 42 /\
   binary_forty_two == hex_forty_two) = ()
