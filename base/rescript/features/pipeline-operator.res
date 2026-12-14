let capitalizeWord = (word: string): string => {
  let head = word->String.slice(~start=0, ~end=1)->String.toUpperCase
  let tail = word->String.slice(~start=1)->String.toLowerCase
  head ++ tail
}

let normalizeName = (raw: string): string =>
  raw
  ->String.trim
  ->String.split(" ")
  ->Array.filter(part => String.length(part) > 0)
  ->Array.map(capitalizeWord)
  ->Array.join(" ")

let normalized = " ada lovelace "->normalizeName
assert(normalized == "Ada Lovelace")
Console.log(normalized)
