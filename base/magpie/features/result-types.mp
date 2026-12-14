module net.parse_port
exports { @parse_port }
imports { std.int::{@parse_i64} }
digest "0000000000000000"

enum TPortResult { Ok { port: i64 }, Err { message: str } }

fn @parse_port(text: str) -> TPortResult {
bb0:
  %parsed: Result<i64, str> = call @parse_i64 { text=%text }
  ret match %parsed {
    Result::Ok { val } => {
      %ok: bool = b.and { lhs=icmp.ge { lhs=%val, rhs=const.i64 1 }, rhs=icmp.le { lhs=%val, rhs=const.i64 65535 } }
      cbr %ok bb_ok bb_range
    bb_ok:
      yield enum.new TPortResult::Ok { port=%val }
    bb_range:
      yield enum.new TPortResult::Err { message=const.str "port out of range" }
    }
    Result::Err { err } => enum.new TPortResult::Err { message=%err }
  }
}
