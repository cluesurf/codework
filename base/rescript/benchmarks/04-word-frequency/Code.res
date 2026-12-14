let countWords = (text: string, topCount: int): (array<(string, int)>, int, int) => {
  let counts: Dict.t<int> = Dict.make()
  let totalWords = ref(0)
  let length = String.length(text)
  let start = ref(-1)

  for index in 0 to length {
    let code = index < length ? String.charCodeAt(text, index)->Float.toInt : 0
    let isAsciiLetter = (code >= 65 && code <= 90) || (code >= 97 && code <= 122)
    if isAsciiLetter {
      if start.contents < 0 {
        start := index
      }
    } else if start.contents >= 0 {
      let word = text->String.slice(~start=start.contents, ~end=index)->String.toLowerCase
      let existing = counts->Dict.get(word)->Option.getOr(0)
      counts->Dict.set(word, existing + 1)
      totalWords := totalWords.contents + 1
      start := -1
    }
  }

  let entries = counts->Dict.toArray
  entries->Array.sort(((wordA, countA), (wordB, countB)) =>
    if countA != countB {
      Float.fromInt(countB - countA)
    } else if wordA < wordB {
      -1.0
    } else if wordA > wordB {
      1.0
    } else {
      0.0
    }
  )

  let uniqueWords = Array.length(entries)
  let limit = topCount < uniqueWords ? topCount : uniqueWords
  (entries->Array.slice(~start=0, ~end=limit), totalWords.contents, uniqueWords)
}
