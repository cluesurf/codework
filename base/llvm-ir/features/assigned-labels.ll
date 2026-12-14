; Store a basic-block address in a register and jump via indirectbr
define i32 @dispatchLabel(i32 %mode) {
entry:
  %is_one = icmp eq i32 %mode, 1
  %target = select i1 %is_one, ptr blockaddress(@dispatchLabel, %L200), ptr blockaddress(@dispatchLabel, %L300)
  indirectbr ptr %target, [label %L200, label %L300]

L200:
  ret i32 200

L300:
  ret i32 300
}
