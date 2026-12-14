; Exact fixed-width integer values and byte sizes
define { i64, i64, i64 } @fixedWidthSizes() {
entry:
  %small = add i8 0, 127
  %port = add i16 0, 65535
  %counter = add i64 0, 1000000000000
  %sz8 = ptrtoint ptr getelementptr (i8, ptr null, i32 1) to i64
  %sz16 = ptrtoint ptr getelementptr (i16, ptr null, i32 1) to i64
  %sz64 = ptrtoint ptr getelementptr (i64, ptr null, i32 1) to i64
  %r0 = insertvalue { i64, i64, i64 } undef, i64 %sz8, 0
  %r1 = insertvalue { i64, i64, i64 } %r0, i64 %sz16, 1
  %r2 = insertvalue { i64, i64, i64 } %r1, i64 %sz64, 2
  ret { i64, i64, i64 } %r2
}
