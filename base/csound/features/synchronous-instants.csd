<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 4410

instr BranchA
  chnset 1, "ready"
endin

instr BranchB
  kReady chnget "ready"
  if kReady == 1 then
    chnset 1, "done"
    printks "tick=0 ready=%d done=1\n", 0, kReady
    turnoff
  endif
endin
</CsInstruments>
<CsScore>
i "BranchA" 0 0.1
i "BranchB" 0 0.1
</CsScore>
</CsoundSynthesizer>
