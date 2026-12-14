use "files"

primitive LineCounter
  // Receives only the granted File handle; opening other paths or sockets is impossible.
  fun count_lines(file: File): USize =>
    var count: USize = 0
    for line in file.lines() do
      count = count + 1
    end
    count

actor Main
  new create(env: Env) =>
    let path = FilePath(FileAuth(env.root), "/tmp/data.txt")
    match OpenFile(path)
    | let file: File =>
      env.out.print(LineCounter.count_lines(file).string())
      file.dispose()
    end
