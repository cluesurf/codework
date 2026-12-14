<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  iTemp = 22
  STier = (iTemp >= 30 ? "hot" : (iTemp >= 15 ? "mild" : "cold"))
  prints "%s\n", STier
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
