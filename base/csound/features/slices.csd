<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  iNums[] = fillarray(10, 20, 30, 40, 50)
  iMid[] = slicearray(iNums, 1, 3)
  iSum = sumarray(iMid)
  prints "sum=%d\n", iSum
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
