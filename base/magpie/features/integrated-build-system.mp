// Build directly with the integrated Magpie CLI: magpie build --name greet-cli --entry src/main.mp
module greet.cli
exports { @main }
imports { std.io::{@println} }
digest "0000000000000000"

fn @main() -> i64 {
bb0:
  call @println { text=const.str "greet-cli ready" }
  ret const.i64 0
}
