Imports System

Public Enum TrafficLight
    Red
    Yellow
    Green
End Enum

Module Program
    Function NextLight(light As TrafficLight) As TrafficLight
        Select Case light
            Case TrafficLight.Red
                Return TrafficLight.Green
            Case TrafficLight.Green
                Return TrafficLight.Yellow
            Case Else
                Return TrafficLight.Red
        End Select
    End Function

    Sub Main()
        Console.WriteLine(NextLight(TrafficLight.Red).ToString())
        Console.WriteLine(NextLight(TrafficLight.Green).ToString())
        Console.WriteLine(NextLight(TrafficLight.Yellow).ToString())
    End Sub
End Module
