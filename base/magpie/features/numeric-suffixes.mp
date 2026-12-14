module numbers.suffixes
exports { @typed_literals }
imports { }
digest "0000000000000000"

struct TSample { small: u8, wide: i64, ratio: f32 }

fn @typed_literals() -> TSample {
bb0:
  %small: u8 = const.u8 255u8
  %wide: i64 = const.i64 1000i64
  %ratio: f32 = const.f32 0.5f32
  %out: TSample = new TSample { small=%small, wide=%wide, ratio=%ratio }
  ret %out
}
