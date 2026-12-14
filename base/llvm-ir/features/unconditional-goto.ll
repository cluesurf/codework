; Unconditional branch to a shared cleanup basic block
declare void @run_cleanup()

define i32 @process(i1 %ok1, i1 %ok2) {
entry:
  br i1 %ok1, label %step2, label %cleanup

step2:
  br i1 %ok2, label %done, label %cleanup

done:
  br label %cleanup

cleanup:
  %code = phi i32 [ -1, %entry ], [ -2, %step2 ], [ 0, %done ]
  call void @run_cleanup()
  ret i32 %code
}
