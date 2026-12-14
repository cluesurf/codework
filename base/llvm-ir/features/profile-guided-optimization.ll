; Profile-guided entry count and 99% hot-path branch weights
define i32 @classify(i32 %x) !prof !0 {
entry:
  %is_fast = icmp sge i32 %x, 0
  br i1 %is_fast, label %fast, label %slow, !prof !1

fast:
  %f = add i32 %x, 1
  ret i32 %f

slow:
  %s = sub i32 0, %x
  ret i32 %s
}

!0 = !{!"function_entry_count", i64 10000}
!1 = !{!"branch_weights", i32 9900, i32 100}
