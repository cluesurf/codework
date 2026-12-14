; Non-power-of-two integer widths i5 and i12
declare { i5, i1 } @llvm.uadd.with.overflow.i5(i5, i5)

define { i5, i1, i12 } @arbitraryWidths() {
entry:
  %sum5 = add i5 12, 7
  %ovf = call { i5, i1 } @llvm.uadd.with.overflow.i5(i5 31, i5 1)
  %did_ovf = extractvalue { i5, i1 } %ovf, 1
  %signed12 = add i12 -2048, 2047
  %r0 = insertvalue { i5, i1, i12 } undef, i5 %sum5, 0
  %r1 = insertvalue { i5, i1, i12 } %r0, i1 %did_ovf, 1
  %r2 = insertvalue { i5, i1, i12 } %r1, i12 %signed12, 2
  ret { i5, i1, i12 } %r2
}
