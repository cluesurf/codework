module ResultTypes

open FStar.Mul
module C = FStar.Char
module S = FStar.String

type result (a e : Type) =
  | Ok : a -> result a e
  | Err : e -> result a e

let rec parse_digits (chars : list C.char) (acc : nat) : Tot (option nat) (decreases chars) =
  match chars with
  | [] -> Some acc
  | ch :: rest ->
      let d = C.int_of_char ch - 48 in
      if d >= 0 && d <= 9 then parse_digits rest (acc * 10 + d)
      else None

let parse_port (text : string) : result int string =
  match S.list_of_string text with
  | [] -> Err "invalid port"
  | chars ->
      match parse_digits chars 0 with
      | None -> Err "invalid port"
      | Some port ->
          if port >= 1 && port <= 65535 then Ok port
          else Err "out of range"
