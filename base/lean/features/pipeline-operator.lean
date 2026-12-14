def capitalizeWord (word : String) : String :=
  match word.toList with
  | [] => ""
  | first :: rest => String.ofList (first.toUpper :: rest)

def normalizeName (raw : String) : String :=
  raw.trimAscii.toString
    |> (·.splitOn " ")
    |> (·.filter (· != ""))
    |> (·.map capitalizeWord)
    |> String.intercalate " "

def formatted : String :=
  " ada lovelace " |> normalizeName
