; Branch into exactly one sign block and append to log
@.pos = private unnamed_addr constant [4 x i8] c"pos\00"
@.zero = private unnamed_addr constant [5 x i8] c"zero\00"
@.neg = private unnamed_addr constant [4 x i8] c"neg\00"
declare void @append_log(ptr, ptr)

define void @record_sign(i32 %n, ptr %log) {
entry:
  %gt = icmp sgt i32 %n, 0
  br i1 %gt, label %pos, label %check_zero
check_zero:
  %eq = icmp eq i32 %n, 0
  br i1 %eq, label %zero, label %neg
pos:
  call void @append_log(ptr %log, ptr @.pos)
  br label %exit
zero:
  call void @append_log(ptr %log, ptr @.zero)
  br label %exit
neg:
  call void @append_log(ptr %log, ptr @.neg)
  br label %exit
exit:
  ret void
}
