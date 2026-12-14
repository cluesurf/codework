Type Rectangle
    rectWidth As Double
    rectHeight As Double
    area As Double
    valid As Boolean
    Declare Constructor(ByVal w As Double, ByVal h As Double)
End Type

Constructor Rectangle(ByVal w As Double, ByVal h As Double)
    If w <= 0.0 OrElse h <= 0.0 Then
        This.valid = False
        Exit Constructor
    End If
    This.rectWidth = w: This.rectHeight = h: This.area = w * h: This.valid = True
End Constructor

Dim As Rectangle okRect = Rectangle(3.0, 6.0)
Dim As Rectangle badRect = Rectangle(-1.0, 4.0)
Print okRect.area, okRect.valid, badRect.valid
