module ErrorPropagation

type result (a e : Type) =
  | Ok : a -> result a e
  | Err : e -> result a e

let ( let? ) (#a #b #e : Type) (r : result a e) (f : a -> result b e) : result b e =
  match r with
  | Ok value -> f value
  | Err msg -> Err msg

let parse_port (raw : string) : result int string =
  if raw = "8080" then Ok 8080
  else if raw = "80" then Ok 80
  else Err "invalid port"

let check_privileged (port : int) : result int string =
  if port < 1024 then Err "privileged port" else Ok port

let open_port (raw : string) : result int string =
  let? port = parse_port raw in
  check_privileged port

let verify_propagation () : Lemma
  (open_port "8080" == Ok 8080 /\ open_port "80" == Err "privileged port") = ()
