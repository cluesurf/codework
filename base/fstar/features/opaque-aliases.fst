module Auth

module S = FStar.String

// In a companion interface `Auth.fsti`, `val token : Type0` seals the alias
// so external modules cannot pass raw `string` values to `token_prefix`.
type token = string

let issue_token (raw : string) : token = raw

let token_prefix (t : token) : string =
  if S.length t >= 3 then S.sub t 0 3 else t

let verify_token () : Lemma (token_prefix (issue_token "abc123") == "abc") = ()
