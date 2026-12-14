; Compare aligned struct (8 bytes) vs packed struct (5 bytes)
%Header = type { i8, i32 }
%PackedHeader = type <{ i8, i32 }>

define { i64, i64 } @compareSizes() {
entry:
  %normal_sz = ptrtoint ptr getelementptr (%Header, ptr null, i32 1) to i64
  %packed_sz = ptrtoint ptr getelementptr (%PackedHeader, ptr null, i32 1) to i64
  %r0 = insertvalue { i64, i64 } undef, i64 %normal_sz, 0
  %r1 = insertvalue { i64, i64 } %r0, i64 %packed_sz, 1
  ret { i64, i64 } %r1
}
