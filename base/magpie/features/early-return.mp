module flow.early_return
exports { @first_even }
imports { }
digest "0000000000000000"

fn @first_even(nums: borrow Vec<i64>) -> i64 {
bb0:
  %len: i64 = vec.len { vec=%nums }
  br bb_loop
bb_loop:
  %i: i64 = phi [bb0: const.i64 0, bb_next: %i_next]
  cbr icmp.lt { lhs=%i, rhs=%len } bb_check bb_miss
bb_check:
  %val: i64 = vec.get { vec=%nums, index=%i }
  cbr icmp.eq { lhs=i.srem { lhs=%val, rhs=const.i64 2 }, rhs=const.i64 0 } bb_hit bb_next
bb_hit:
  ret %val
bb_next:
  %i_next: i64 = i.add { lhs=%i, rhs=const.i64 1 }
  br bb_loop
bb_miss:
  ret const.i64 -1
}
