module net.privileged
exports { @check_privileged, @validate_port }
imports { net.parse_port::{@parse_port, TPortResult} }
digest "0000000000000000"

fn @check_privileged(port: i64) -> TPortResult {
bb0:
  %low: bool = icmp.lt { lhs=%port, rhs=const.i64 1024 }
  cbr %low bb_err bb_ok
bb_err:
  ret enum.new TPortResult::Err { message=const.str "privileged port" }
bb_ok:
  ret enum.new TPortResult::Ok { port=%port }
}

fn @validate_port(raw: str) -> TPortResult {
bb0:
  %parsed: TPortResult = call @parse_port { text=%raw }
  %out: TPortResult = match %parsed {
    TPortResult::Ok { port } => call @check_privileged { port=%port }
    TPortResult::Err { message } => enum.new TPortResult::Err { message=%message }
  }
  ret %out
}
