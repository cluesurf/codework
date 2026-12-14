module CustomPrecedence

open FStar.Mul

// In F*, an infix operator's precedence follows its leading symbol:
// leading '*' binds tighter than '+' and '-', matching multiplication.
let ( *++ ) (a b : int) : int = a * b + 1

let right_grouped : int = 1 + 2 *++ 3
let left_grouped : int = 2 *++ 3 + 1

let verify_precedence () : Lemma (right_grouped == 8 /\ left_grouped == 8) = ()
