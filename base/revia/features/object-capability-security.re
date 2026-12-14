re 0.1 compact
unit @sandbox_reader

// Only the explicitly passed read-only file capability is reachable.
fn @count_lines(%reader: fs.read_file@0.1.0) -> result<int, text.utf8> {
  return match %reader.read_utf8() {
    ok(%content) => ok(list.length(text.lines(%content)))
    err(%e) => err(%e)
  }
}

cap @data_file: fs.read_file@0.1.0(path: "/tmp/data.txt")

fn @run() -> result<int, text.utf8> {
  return @count_lines(@data_file)
}
