<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  iPrimes[] = fillarray(2, 3, 5, 7, 11)
  iLen = lenarray(iPrimes)
  prints "(%d, %d, %d)\n", iLen, iPrimes[0], iPrimes[iLen - 1]
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
