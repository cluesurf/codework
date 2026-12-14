module ZeroSizedTypes

module G = FStar.Ghost

type verified =
  | Verified

// `Ghost.erased verified` preserves static verification identity while
// erasing completely to 0 runtime bytes under OCaml/C extraction.
type token = {
  value : int;
  marker : G.erased verified;
}

let make_token (n : int) : token =
  { value = n; marker = G.hide Verified }

let verify_token (t : token) : int =
  t.value

let check_token () : Lemma (verify_token (make_token 7) == 7) = ()
