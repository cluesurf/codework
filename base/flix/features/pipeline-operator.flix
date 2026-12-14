def capitalizeWord(word: String): String =
    if (String.isEmpty(word)) ""
    else "${String.toUpperCase(String.takeLeft(1, word))}${String.toLowerCase(String.dropLeft(1, word))}"

def normalizeName(raw: String): String =
    raw
        |> String.trim
        |> String.splitOn({substr = " "})
        |> List.map(capitalizeWord)
        |> List.join(" ")

def main(): Unit \ IO =
    println(" ada lovelace " |> normalizeName)
