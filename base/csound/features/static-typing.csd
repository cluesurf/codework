<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
opcode LineTotal, i, ii
  iUnitPrice, iQuantity xin
  xout iUnitPrice * iQuantity
endop

instr 1
  iTotal = LineTotal(15, 3)
  prints "%d\n", iTotal
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
