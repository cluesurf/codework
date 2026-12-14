<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  ; Leading rate/type prefixes: i (init scalar), k (control), S (string), [] (array)
  iCount = 2
  iScores[] = fillarray(10, 20)
  SMode = "active"
  iTotal = iCount + lenarray(iScores)
  prints "%s: %d\n", SMode, iTotal
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
