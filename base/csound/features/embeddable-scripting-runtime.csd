<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
; Embedded hosts call csoundCompileCsdText + csoundGetControlChannel(cs, "result")
instr 1
  iAnswer = 6 * 7
  chnset iAnswer, "result"
  prints "result=%d\n", iAnswer
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
