<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
; Compiled and executed in-browser via @csound/browser WebAssembly engine
opcode Add, i, ii
  iA, iB xin
  xout iA + iB
endop

instr 1
  iSum = Add(20, 22)
  chnset iSum, "sum"
  prints "%d\n", iSum
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
