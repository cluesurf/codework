use "collections"
use "files"

class WordEntry is Comparable[WordEntry]
  let word: String
  let count: USize

  new create(word': String, count': USize) =>
    word = word'
    count = count'

  fun box compare(that: box->WordEntry): Compare =>
    if count != that.count then
      if count > that.count then Less else Greater end
    else
      word.compare(that.word)
    end

actor Main
  new create(env: Env) =>
    let input_path =
      try
        env.args(1)?
      else
        env.err.print("Usage: main <input_file> [top_n]")
        env.exitcode(1)
        return
      end

    var top_n: USize = 10
    try
      top_n = env.args(2)?.usize()?
    end

    let data: Array[U8] val =
      match OpenFile(FilePath(FileAuth(env.root), input_path))
      | let file: File =>
        let buf = file.read(file.size())
        file.dispose()
        consume buf
      else
        env.err.print("Failed to open input file: " + input_path)
        env.exitcode(1)
        return
      end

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
    var idx: USize = 0
    while idx < limit do
      try
        let e = entries(idx)?
        env.out.print(e.word + " " + e.count.string())
      end
      idx = idx + 1
    end
    env.out.print("total " + total.string() + " unique " + entries.size().string())
