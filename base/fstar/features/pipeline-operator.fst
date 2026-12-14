module PipelineOperator

module C = FStar.Char
module L = FStar.List.Tot
module S = FStar.String

let capitalize_word (word : string) : string =
  match S.list_of_string word with
  | [] -> ""
  | head :: tail ->
      let code = C.int_of_char head in
      let upper =
        if code >= 97 && code <= 122 then C.char_of_int (code - 32) else head
      in
      S.string_of_list (upper :: tail)

let normalize_name (raw : string) : string =
  raw
  |> S.split [' ']
  |> L.filter (fun w -> S.length w > 0)
  |> L.map capitalize_word
  |> S.concat " "

let formatted : string = " ada lovelace " |> normalize_name
