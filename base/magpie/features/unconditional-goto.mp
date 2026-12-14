module flow.cleanup
exports { @process }
imports { }
digest "0000000000000000"

fn @process(ok1: bool, ok2: bool) -> i64 {
bb0:
  cbr %ok1 bb_step2 bb_cleanup
bb_step2:
  cbr %ok2 bb_success bb_cleanup
bb_success:
  %status_ok: i64 = const.i64 0
  br bb_cleanup
bb_cleanup:
  %code: i64 = phi [bb0: const.i64 1, bb_step2: const.i64 2, bb_success: %status_ok]
  ret %code
}
