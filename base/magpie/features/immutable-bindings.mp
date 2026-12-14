module net.port
exports { @next_port }
imports { }
digest "0000000000000000"

fn @next_port() -> i64 {
bb0:
  %port: i64 = const.i64 8080
  %next_port: i64 = i.add { lhs=%port, rhs=const.i64 1 }
  // Reassigning %port = const.i64 9090 is rejected statically
  ret %next_port
}
