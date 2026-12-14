module InfixApplication

let divides (a : int{a <> 0}) (b : int) : bool =
  b % a = 0

let first_check : bool = 3 `divides` 12
let second_check : bool = 5 `divides` 12

let verify_infix () : Lemma (first_check == true /\ second_check == false) = ()
