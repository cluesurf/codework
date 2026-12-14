<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  SLabel = "pi"
  iValue = 3.14159
  SRow = sprintf("%-6s %.2f", SLabel, iValue)
  prints "%s\n", SRow
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
