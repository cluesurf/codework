PROC bitOps()
  DEF maskA = %1100, maskB = %1010
  DEF andVal, orVal, xorVal, notVal
  andVal := maskA AND maskB
  orVal  := maskA OR maskB
  xorVal := maskA EOR maskB
  notVal := Not(maskA) AND %1111
ENDPROC andVal, orVal, xorVal, notVal
