<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
opcode Halvings, i, i
  iN xin
  iCount = 0
  while iN > 1 do
    iN = int(iN / 2)
    iCount += 1
  od
  xout iCount
endop

instr 1
  prints "%d %d\n", Halvings(1), Halvings(16)
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
