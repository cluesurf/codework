<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
; Double the input value and return 2 * n.
opcode DoubleValue, i, i
  iN xin
  xout iN * 2 ; multiply input by 2
endop

instr 1
  iRes = DoubleValue(21)
  prints "%d\n", iRes
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
