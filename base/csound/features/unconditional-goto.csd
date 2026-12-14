<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
opcode Process, i, ii
  iOk1, iOk2 xin
  iResult = 0
  if iOk1 == 0 igoto cleanup
  if iOk2 == 0 igoto cleanup
  iResult = 1
cleanup:
  prints "cleanup ran, result=%d\n", iResult
  xout iResult
endop

instr 1
  iOut = Process(1, 0)
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
