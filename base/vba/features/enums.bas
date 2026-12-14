Option Explicit

Public Enum TrafficLight
    Red = 0
    Yellow = 1
    Green = 2
End Enum

Public Function NextLight(ByVal light As TrafficLight) As TrafficLight
    Select Case light
        Case TrafficLight.Red: NextLight = TrafficLight.Green
        Case TrafficLight.Green: NextLight = TrafficLight.Yellow
        Case TrafficLight.Yellow: NextLight = TrafficLight.Red
    End Select
End Function
