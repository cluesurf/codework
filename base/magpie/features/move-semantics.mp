module mem.move_str
exports { @consume, @main }
imports { }
digest "0000000000000000"

fn @consume(text: own str) -> i64 {
bb0:
  %len: i64 = str.len { text=%text }
  drop %text
  ret %len
}

fn @main() -> i64 {
bb0:
  %buf: own str = str.alloc { lit=const.str "owned buffer" }
  %n: i64 = call @consume { text=move %buf }
  // Reading %buf after move is rejected statically
  ret %n
}
