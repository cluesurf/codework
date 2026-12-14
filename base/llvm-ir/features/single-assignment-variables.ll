; Every local SSA register is assigned exactly once
define i1 @verifySingleAssignment() {
entry:
  %answer = add i32 0, 42
  %consistent = icmp eq i32 %answer, 42
  ; Reassigning %answer = add i32 0, 99 is rejected by the LLVM IR verifier
  %other = add i32 0, 99
  %distinct = icmp ne i32 %answer, %other
  %ok = and i1 %consistent, %distinct
  ret i1 %ok
}
