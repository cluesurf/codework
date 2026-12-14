module NominalCompatibility

type account =
  | Account : id:int -> account

type customer =
  | Customer : id:int -> customer

let close_account (a : account) : string =
  match a with
  | Account id -> "closed-" ^ string_of_int id

let closed : string = close_account (Account 1)
// Passing `Customer 1` to `close_account` is rejected as a nominal type error.

let verify_nominal () : Lemma (closed == "closed-1") = ()
