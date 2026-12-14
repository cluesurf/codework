use "files"

actor Main
  new create(env: Env) =>
    let input_path =
      try
        env.args(1)?
      else
        env.err.print("Usage: test <input_file>")
        env.exitcode(1)
        return
      end

    let text: String =
      match OpenFile(FilePath(FileAuth(env.root), input_path))
      | let file: File =>
        let buf = file.read(file.size())
        file.dispose()
        String.from_array(consume buf)
      else
        env.err.print("Failed to open input file: " + input_path)
        env.exitcode(1)
        return
      end

    for line in ExpressionEvaluator.evaluate_text(text).values() do
      env.out.print(line)
    end
