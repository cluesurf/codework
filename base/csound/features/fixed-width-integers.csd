<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  ; Csound stores numeric scalars as 64-bit MYFLT (double) with exact 53-bit integers
  iSmall = 127
  iPort = 65535
  iCounter = 1000000000000
  prints "small=%d port=%d counter=%.0f\n", iSmall, iPort, iCounter
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
