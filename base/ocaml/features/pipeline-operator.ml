let normalize_name raw =
  raw
  |> String.trim
  |> String.split_on_char ' '
  |> List.filter (fun word -> word <> "")
  |> List.map String.capitalize_ascii
  |> String.concat " "

let () = print_endline (normalize_name "  ada lovelace  ")
