module Formatting {
  fun titleCaseName : String {
    " ada lovelace "
    |> String.trim()
    |> String.split(" ")
    |> Array.map((word : String) : String { String.capitalize(word) })
    |> String.join(" ")
  }
}
