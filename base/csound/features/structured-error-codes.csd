<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  ; Rate/type checker rejects assigning a string to an i-rate numeric variable:
  ; error: syntax error / type mismatch (iValue = "abc")
  iValue = 42
  SLabel = "abc"
  prints "%s=%d\n", SLabel, iValue
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
