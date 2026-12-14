<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
opcode Greet, S, Sj
  ; Optional j parameter defaults to -1 when omitted
  SName, iAsk xin
  SPunct = (iAsk == 1 ? "?" : "!")
  xout sprintf("Hello, %s%s", SName, SPunct)
endop

instr 1
  prints "%s\n", Greet("Ada")
  prints "%s\n", Greet("Ada", 1)
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
