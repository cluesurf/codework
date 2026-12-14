module app.entry
exports { @main }
imports { std.io::{@println} }
digest "0000000000000000"

fn @main() -> i64 {
bb0:
  call @println { text=const.str "ready" }
  ret const.i64 0
}
