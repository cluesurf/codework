<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  iSum = 0
  iIdx = 1
step:
  iSum += iIdx * iIdx
  loop_le iIdx, 1, 5, step
  prints "sum=%d\n", iSum
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
