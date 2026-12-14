EnableExplicit

Define signedVal.l = -16
Define leftShift.l = 3 << 2
Define arithRight.l = signedVal >> 2
Define logicalRight.q = ((signedVal & $FFFFFFFF) >> 2)

Debug leftShift
Debug arithRight
Debug logicalRight
