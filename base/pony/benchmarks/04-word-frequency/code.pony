use "collections"

class WordEntry is Comparable[WordEntry]
  let word: String
  let count: USize

  new create(word': String, count': USize) =>
    word = word'
    count = count'

  fun box eq(that: box->WordEntry): Bool =>
    (count == that.count) and (word == that.word)

  fun box lt(that: box->WordEntry): Bool =>
    if count != that.count then
      count > that.count
    else
      word < that.word
    end

  fun box compare(that: box->WordEntry): Compare =>
    if count != that.count then
      if count > that.count then Less else Greater end
    else
      word.compare(that.word)
    end

primitive WordFrequency
  fun count_words(data: Array[U8] val, top_n: USize): (Array[WordEntry], USize, USize) =>
    let counts = Map[String, USize]
    let word_buf = String(64)
    var total: USize = 0

    for byte in data.values() do
      if (byte >= 'A') and (byte <= 'Z') then
        word_buf.push(byte + 32)
      elseif (byte >= 'a') and (byte <= 'z') then
        word_buf.push(byte)
      elseif word_buf.size() > 0 then
        let word: String = word_buf.clone()
        word_buf.clear()
        counts(word) = counts.get_or_else(word, 0) + 1
        total = total + 1
      end
    end

    if word_buf.size() > 0 then
      let word: String = word_buf.clone()
      counts(word) = counts.get_or_else(word, 0) + 1
      total = total + 1
    end

    let entries = Array[WordEntry](counts.size())
    for (w, c) in counts.pairs() do
      entries.push(WordEntry(w, c))
    end
    Sort[Array[WordEntry], WordEntry](entries)

    let limit = top_n.min(entries.size())
    let top_entries = Array[WordEntry](limit)
    var idx: USize = 0
    while idx < limit do
      try
        top_entries.push(entries(idx)?)
      end
      idx = idx + 1
    end
    (top_entries, total, entries.size())
