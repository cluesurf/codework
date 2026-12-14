module Auth : sig
  type token

  val issue_token : string -> token
  val token_prefix : token -> string
end = struct
  type token = string

  let issue_token raw = raw
  let token_prefix token = String.sub token 0 (min 3 (String.length token))
end

(* Outside [Auth], [Auth.token_prefix "abc123"] is rejected at compile time. *)
let () =
  let issued = Auth.issue_token "abc123" in
  assert (Auth.token_prefix issued = "abc");
  print_endline (Auth.token_prefix issued)
