' Class module: Rectangle.cls
Option Explicit

Public Width As Double
Public Height As Double
Public Area As Double

Private Sub Class_Initialize()
    Width = 1: Height = 1: Area = 1
End Sub

Public Sub Init(ByVal w As Double, ByVal h As Double)
    If w <= 0 Or h <= 0 Then Err.Raise vbObjectError + 1, , "Dimensions must be positive"
    Width = w
    Height = h
    Area = w * h
End Sub
