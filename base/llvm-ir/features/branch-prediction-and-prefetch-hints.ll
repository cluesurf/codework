; Branch expect metadata and cache prefetch intrinsic
declare i1 @llvm.expect.i1(i1, i1)
declare void @llvm.prefetch.p0(ptr, i32 immarg, i32 immarg, i32 immarg)

define i32 @sumNonZero(ptr %items, i64 %len) {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %next, %latch ]
  %acc = phi i32 [ 0, %entry ], [ %acc2, %latch ]
  %pf_idx = add i64 %i, 8
  %pf_ptr = getelementptr i32, ptr %items, i64 %pf_idx
  call void @llvm.prefetch.p0(ptr %pf_ptr, i32 0, i32 3, i32 1)
  %p = getelementptr inbounds i32, ptr %items, i64 %i
  %v = load i32, ptr %p, align 4
  %nz = icmp ne i32 %v, 0
  %likely = call i1 @llvm.expect.i1(i1 %nz, i1 true)
  br i1 %likely, label %add, label %latch, !prof !0
add:
  %sum = add i32 %acc, %v
  br label %latch
latch:
  %acc2 = phi i32 [ %acc, %loop ], [ %sum, %add ]
  %next = add nuw i64 %i, 1
  %more = icmp ult i64 %next, %len
  br i1 %more, label %loop, label %exit
exit:
  ret i32 %acc2
}
!0 = !{!"branch_weights", i32 99, i32 1}
