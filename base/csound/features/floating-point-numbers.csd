<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
opcode CircleArea, i, i
  iRadius xin
  xout 3.141592653589793 * iRadius * iRadius
endop

instr 1
  iArea = CircleArea(2.5)
  iInf = 1.0 / 0.0
  iNan = 0.0 / 0.0
  prints "area=%.15f inf=%f nanSelfEq=%d\n", iArea, iInf, (iNan == iNan ? 1 : 0)
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
