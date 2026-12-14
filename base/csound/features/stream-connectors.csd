<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
connect "PipeA", "out", "Mixer", "in"
connect "PipeB", "out", "Mixer", "in"

instr PipeA
  outletk "out", 300
endin

instr PipeB
  outletk "out", 400
endin

instr Mixer
  kSum inletk "in"
  printks "mixed=%.1f K\n", 0, kSum / 2
  turnoff
endin
</CsInstruments>
<CsScore>
i "PipeA" 0 0.05
i "PipeB" 0 0.05
i "Mixer" 0 0.05
</CsScore>
</CsoundSynthesizer>
