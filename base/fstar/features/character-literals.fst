module CharacterLiterals

module C = FStar.Char

let letter : C.char = 'A'
let omega : C.char = 'Ω'

let letter_code : nat = C.int_of_char letter
let omega_code : nat = C.int_of_char omega

let verify_codes () : Lemma (letter_code == 65 /\ omega_code == 937) = ()
