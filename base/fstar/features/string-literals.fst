module StringLiterals

module S = FStar.String

let greeting : string = "Hello, \"world\"\n"
let greeting_length : nat = S.length greeting

let verify_greeting () : Lemma (greeting_length == 15) = ()
