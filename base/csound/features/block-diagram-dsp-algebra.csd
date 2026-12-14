<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
sr = 4
ksmps = 1

instr OnePole
  kImpulse[] = fillarray(1.0, 0.0, 0.0, 0.0)
  kIdx init 0
  aPrev init 0
  if kIdx < 4 then
    aIn = a(kImpulse[kIdx])
    aOut = aIn + 0.5 * aPrev
    aPrev = aOut
    printks "y[%d]=%.3f\n", 0, kIdx, k(aOut)
    kIdx += 1
  endif
endin
</CsInstruments>
<CsScore>
i "OnePole" 0 1
</CsScore>
</CsoundSynthesizer>
