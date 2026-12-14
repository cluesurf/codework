def normalize_spaces [n] (text: [n]u8) : [n]u8 =
  map (\c -> if c == '\t' || c == '\n' then ' ' else c) text

def trim_spaces [n] (text: [n]u8) : []u8 =
  let start = loop i = 0i64 while i < n && text[i] == ' ' do i + 1
  let stop = loop j = n while j > start && text[j - 1] == ' ' do j - 1
  in text[start:stop]

def capitalize_words [n] (text: [n]u8) : [n]u8 =
  tabulate n (\i ->
    let c = text[i]
    let at_start = i == 0 || text[i - 1] == ' '
    in if at_start && c >= 'a' && c <= 'z' then c - 32 else c)

def normalize_name [n] (raw: [n]u8) : []u8 =
  raw |> normalize_spaces |> trim_spaces |> capitalize_words

entry main : []u8 =
  " ada lovelace " |> normalize_name
