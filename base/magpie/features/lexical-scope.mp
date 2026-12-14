module scope.lexical
exports { @add_base, @caller }
imports { }
digest "0000000000000000"

const @base: i64 = 10

fn @add_base(x: i64) -> i64 {
bb0:
  %sum: i64 = i.add { lhs=%x, rhs=@base }
  ret %sum
}

fn @caller() -> i64 {
bb0:
  %base: i64 = const.i64 100
  %res: i64 = call @add_base { x=const.i64 5 }
  ret %res
}
