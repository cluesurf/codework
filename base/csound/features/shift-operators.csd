<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  iLeft = 3 << 2
  iArithRight = -16 >> 2
  iUnsigned = (-16 & 4294967295) >> 2
  prints "left=%d arith=%d logical=%d\n", iLeft, iArithRight, iUnsigned
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
