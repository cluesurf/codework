// Build standalone native binary: magpie build --entry hello.mp
module demo.hello
exports { @main }
imports { std.io::{@println} }
digest "0000000000000000"

fn @main() -> i64 {
bb0:
  %msg: str = const.str "Hello, Ada!"
  call @println { text=%msg }
  ret const.i64 0
}
