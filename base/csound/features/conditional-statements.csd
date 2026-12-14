<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
opcode RecordSign, S, i
  iN xin
  if iN > 0 then
    STag = "pos"
  elseif iN == 0 then
    STag = "zero"
  else
    STag = "neg"
  endif
  xout STag
endop

instr 1
  prints "%s %s %s\n", RecordSign(4), RecordSign(0), RecordSign(-7)
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
