<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 4410

instr 1
  ; Control-rate (k-rate) clock samples data when mask is true and holds last value
  kData[] = fillarray(10, 20, 30, 40)
  kMask[] = fillarray(1, 0, 1, 0)
  kIdx init 0
  kHeld init 0
  if kIdx < 4 then
    if kMask[kIdx] == 1 then
      kHeld = kData[kIdx]
    endif
    printks "tick=%d held=%d\n", 0, kIdx, kHeld
    kIdx += 1
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 0.45
</CsScore>
</CsoundSynthesizer>
