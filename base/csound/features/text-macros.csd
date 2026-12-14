<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
#define MAX_VALUE(A'B) # ((($A) > ($B)) ? ($A) : ($B)) #

instr 1
  iFirst = $MAX_VALUE(10'25)
  iSecond = $MAX_VALUE(3 + 4'6)
  prints "%d %d\n", iFirst, iSecond
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
