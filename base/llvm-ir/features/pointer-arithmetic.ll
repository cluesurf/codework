; Scaled element offsets via getelementptr and pointer difference
define { i32, i64 } @pointerArith(ptr %values) {
entry:
  %p2 = getelementptr inbounds i32, ptr %values, i64 2
  %val2 = load i32, ptr %p2, align 4
  %p3 = getelementptr inbounds i32, ptr %values, i64 3
  %addr0 = ptrtoint ptr %values to i64
  %addr3 = ptrtoint ptr %p3 to i64
  %bytes = sub i64 %addr3, %addr0
  %elems = ashr exact i64 %bytes, 2
  %r0 = insertvalue { i32, i64 } undef, i32 %val2, 0
  %r1 = insertvalue { i32, i64 } %r0, i64 %elems, 1
  ret { i32, i64 } %r1
}
