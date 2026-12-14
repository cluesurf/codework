LOCAL thermo
thermo = CREATEOBJECT("Thermostat")
thermo.targetTemp = 22
thermo.targetTemp = 19
? thermo.log.Item(1), thermo.log.Item(2)  && "20->22", "22->19"

DEFINE CLASS Thermostat AS Custom
  targetTemp = 20
  log = .NULL.
  PROCEDURE Init
    THIS.log = CREATEOBJECT("Collection")
  ENDPROC
  PROCEDURE targetTemp_Assign(vNewVal)
    THIS.log.Add(TRANSFORM(THIS.targetTemp) + "->" + TRANSFORM(vNewVal))
    THIS.targetTemp = vNewVal
  ENDPROC
ENDDEFINE
