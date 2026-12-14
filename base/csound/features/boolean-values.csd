<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  iIsReady = 1
  iHasError = 0
  iCanRun = (iIsReady && !iHasError ? 1 : 0)
  iBlocked = (!iIsReady || iHasError ? 1 : 0)
  prints "canRun=%d blocked=%d\n", iCanRun, iBlocked
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
