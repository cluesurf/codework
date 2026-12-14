<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
; Instance-local arrays are deterministically reclaimed when each note ends
instr 1
  iVec[] = fillarray(10, 20, 30)
  iSum = sumarray(iVec)
  iVec[0] = 99
  prints "sum=%d updated=%d\n", iSum, iVec[0]
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
