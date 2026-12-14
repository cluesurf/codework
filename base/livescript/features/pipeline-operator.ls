capitalize = (word) -> word.0.to-upper-case! + word.slice 1

result = " ada lovelace "
  |> (.trim!)
  |> (.split /\s+/)
  |> (.map capitalize)
  |> (.join " ")

console.log result
