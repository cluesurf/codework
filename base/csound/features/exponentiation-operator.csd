<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  iRightAssoc = 2 ^ (3 ^ 2)
  iNegPow = -2 ^ 2
  prints "pow=%d negPow=%d\n", iRightAssoc, iNegPow
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
