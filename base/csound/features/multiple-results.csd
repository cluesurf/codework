<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
opcode DivMod, ii, ii
  iDividend, iDivisor xin
  iQuot = int(iDividend / iDivisor)
  iRem = iDividend % iDivisor
  xout iQuot, iRem
endop

instr 1
  iQ, iR DivMod 17, 5
  prints "quot=%d rem=%d\n", iQ, iR
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
