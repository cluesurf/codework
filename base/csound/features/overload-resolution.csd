<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
opcode Describe, S, i
  iVal xin
  xout sprintf("int: %d", iVal)
endop

opcode Describe, S, S
  SVal xin
  xout sprintf("text: %s", SVal)
endop

opcode Describe, S, ii
  iA, iB xin
  xout sprintf("pair: %d", iA + iB)
endop

instr 1
  prints "%s | %s | %s\n", Describe(7), Describe("hi"), Describe(3, 4)
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
