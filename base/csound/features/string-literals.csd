<CsoundSynthesizer>
<CsOptions>
-n
</CsOptions>
<CsInstruments>
instr 1
  SGreeting = "Hello, \"world\"\n"
  iLen = strlen(SGreeting)
  prints "%s", SGreeting
  prints "len=%d\n", iLen
endin
</CsInstruments>
<CsScore>
i 1 0 0.01
</CsScore>
</CsoundSynthesizer>
