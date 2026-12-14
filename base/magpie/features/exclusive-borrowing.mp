module mem.exclusive_borrow
exports { @append_value, @main }
imports { }
digest "0000000000000000"

fn @append_value(list: mutborrow Vec<i64>, val: i64) -> unit {
bb0:
  vec.push { vec=%list, val=%val }
  ret unit
}

fn @main() -> i64 {
bb0:
  %items: own Vec<i64> = vec.new<i64> [const.i64 1, const.i64 2]
  %mut_ref: mutborrow Vec<i64> = borrow.mut %items
  call @append_value { list=%mut_ref, val=const.i64 9 }
  %view: borrow Vec<i64> = borrow.shared %items
  ret vec.len { vec=%view }
}
