<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  iMaskA = 12 ; 0b1100
  iMaskB = 10 ; 0b1010
  iAnd = iMaskA & iMaskB
  iOr  = iMaskA | iMaskB
  iXor = iMaskA # iMaskB
  iNot = (~iMaskA) & 15
  prints "and=%d or=%d xor=%d not=%d\n", iAnd, iOr, iXor, iNot
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
