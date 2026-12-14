<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
giCalls = 0

opcode GetIndex, i, 0
  giCalls += 1
  xout 1
endop

instr 1
  iCounts[] = fillarray(10, 20, 30)
  iIdx = GetIndex()
  iCounts[iIdx] += 5
  prints "slot=%d calls=%d\n", iCounts[1], giCalls
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
