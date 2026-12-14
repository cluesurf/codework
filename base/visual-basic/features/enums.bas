Option Explicit

Public Enum TrafficLight
    Red = 0
    Yellow = 1
    Green = 2
End Enum

Public Function NextLight(ByVal Light As TrafficLight) As TrafficLight
    Select Case Light
        Case Red: NextLight = Green
        Case Green: NextLight = Yellow
        Case Yellow: NextLight = Red
    End Select
End Function
