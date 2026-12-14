Option _Explicit

Dim radius As Double, area As Double, zero As Double
Dim infVal As Double, nanVal As Double
radius = 2.5
area = 3.141592653589793# * radius * radius
Print area

zero = 0#
On Error Resume Next
infVal = 1# / zero
nanVal = zero / zero
Print infVal; nanVal; (nanVal <> nanVal)
End
