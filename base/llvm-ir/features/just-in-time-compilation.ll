; Execute via LLVM ORC JIT: lli --jit-kind=orc sum_step.ll
define i64 @sum_step(i64 %n) {
entry:
  br label %loop
loop:
  %i = phi i64 [ 1, %entry ], [ %next, %loop ]
  %acc = phi i64 [ 0, %entry ], [ %sum, %loop ]
  %sum = add i64 %acc, %i
  %next = add i64 %i, 1
  %cont = icmp sle i64 %next, %n
  br i1 %cont, label %loop, label %exit
exit:
  ret i64 %sum
}

define i64 @main() {
entry:
  %total = call i64 @sum_step(i64 100000)
  ret i64 %total
}
