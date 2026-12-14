<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
opcode ReadAt, i, i[]i
  iNums[], iIndex xin
  if iIndex < 0 || iIndex >= lenarray(iNums) then
    initerror "index out of bounds"
  endif
  xout iNums[iIndex]
endop

instr 1
  iNums[] = fillarray(10, 20, 30)
  prints "valid=%d\n", ReadAt(iNums, 2)
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
