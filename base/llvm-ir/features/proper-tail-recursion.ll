; Guaranteed tail-call elimination via musttail and fastcc
define fastcc i64 @sumTo(i64 %n, i64 %acc) {
entry:
  %done = icmp sle i64 %n, 0
  br i1 %done, label %base, label %step

base:
  ret i64 %acc

step:
  %next_n = sub nsw i64 %n, 1
  %next_acc = add nsw i64 %acc, %n
  %res = musttail call fastcc i64 @sumTo(i64 %next_n, i64 %next_acc)
  ret i64 %res
}
