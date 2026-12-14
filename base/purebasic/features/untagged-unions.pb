EnableExplicit

Structure FloatBits
  StructureUnion
    f.f
    bits.l
  EndStructureUnion
EndStructure

Define value.FloatBits
value\f = 1.0
Debug "0x" + RSet(Hex(value\bits, #PB_Long), 8, "0")
