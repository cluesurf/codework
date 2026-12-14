; Cross-unit LTO module: clang -flto -O2 math_unit.ll main_unit.ll -o app
define dso_local i32 @double_val(i32 %x) {
entry:
  %res = shl nsw i32 %x, 1
  ret i32 %res
}

define i32 @main() {
entry:
  %ans = call i32 @double_val(i32 21)
  ret i32 %ans
}

!llvm.module.flags = !{!0}
!0 = !{i32 1, !"EnableSplitLTOUnit", i32 1}
