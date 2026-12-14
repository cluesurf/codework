use "files"

actor Main
  new create(env: Env) =>
    let input_path =
      try
        env.args(1)?
      else
        env.err.print("Usage: test <input_file> [top_n]")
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

    (let top_entries, let total, let unique) = WordFrequency.count_words(data, top_n)
    for e in top_entries.values() do
      env.out.print(e.word + " " + e.count.string())
    end
    env.out.print("total " + total.string() + " unique " + unique.string())
