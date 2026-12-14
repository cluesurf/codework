module LiteralPatterns

let http_label (code : int) : string =
  match code with
  | 200 -> "ok"
  | 404 -> "not_found"
  | 500 -> "server_error"
  | _ -> "other"

let verify_http () : Lemma
  (http_label 200 == "ok" /\
   http_label 404 == "not_found" /\
   http_label 418 == "other") = ()
