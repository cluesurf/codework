<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
opcode PickLabel, S, i
  iFlag xin
  if iFlag != 0 then
    SLabel = "enabled"
  else
    SLabel = "disabled"
  endif
  ; SLabel remains in scope across the enclosing opcode body
  xout SLabel
endop

instr 1
  prints "%s\n", PickLabel(1)
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
