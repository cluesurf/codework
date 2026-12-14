module csv
exports { @format }
imports { }
digest "0000000000000000"
fn @format(x: str) -> str { bb0: ret str.concat { lhs=%x, rhs=const.str "," } }

module tsv
exports { @format }
imports { }
digest "0000000000000000"
fn @format(x: str) -> str { bb0: ret str.concat { lhs=%x, rhs=const.str "\t" } }

module app.main
exports { @main }
imports { csv::{@format}, tsv::{@format} }
digest "0000000000000000"
fn @main() -> str {
bb0:
  %c: str = call csv::@format { x=const.str "a" }
  %t: str = call tsv::@format { x=const.str "b" }
  ret str.concat { lhs=%c, rhs=%t }
}
