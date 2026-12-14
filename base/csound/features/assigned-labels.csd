<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  iMode = p4
  iResult = 0
  if iMode == 1 igoto label200
  if iMode == 2 igoto label300
label200:
  iResult = 200
  igoto done
label300:
  iResult = 300
done:
  prints "mode=%d result=%d\n", iMode, iResult
endin
</CsInstruments>
<CsScore>
i 1 0 0.01 1
i 1 0.02 0.01 2
</CsScore>
</CsoundSynthesizer>
