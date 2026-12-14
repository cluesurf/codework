module ZeroAmbientIOPurity

module C = FStar.Char
module L = FStar.List.Tot
module S = FStar.String

let to_lower_char (ch : C.char) : Tot C.char =
  let code = C.int_of_char ch in
  if code >= 65 && code <= 90 then C.char_of_int (code + 32)
  else ch

// `Tot` has zero ambient I/O capability: clock, filesystem, and environment
// primitives require `IO`/`ML` and cannot be called here.
let normalize_name (raw : string) : Tot string =
  raw
  |> S.list_of_string
  |> L.filter (fun ch -> ch <> ' ')
  |> L.map to_lower_char
  |> S.string_of_list

let verify_pure_norm () : Lemma (normalize_name " Ada " == "ada") = ()
