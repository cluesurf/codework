<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
opcode ClassifySign, S, i
  iN xin
  if iN > 0 then
    SRes = "positive"
  elseif iN < 0 then
    SRes = "negative"
  else
    SRes = "zero"
  endif
  xout SRes
endop

instr 1
  prints "%s %s %s\n", ClassifySign(5), ClassifySign(-2), ClassifySign(0)
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
