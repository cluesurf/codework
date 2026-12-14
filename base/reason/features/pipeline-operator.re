let normalizeName = raw =>
  raw
  |> String.trim
  |> String.split_on_char(' ')
  |> List.filter(word => word != "")
  |> List.map(String.capitalize_ascii)
  |> String.concat(" ");

let () = {
  let formatted = "  ada lovelace  " |> normalizeName;
  assert(formatted == "Ada Lovelace");
  print_endline(formatted);
};
