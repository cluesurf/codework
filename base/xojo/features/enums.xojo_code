Enum TrafficLight
  Red
  Yellow
  Green
End Enum

Function NextLight(light As TrafficLight) As TrafficLight
  Select Case light
  Case TrafficLight.Red
    Return TrafficLight.Green
  Case TrafficLight.Green
    Return TrafficLight.Yellow
  Case TrafficLight.Yellow
    Return TrafficLight.Red
  End Select
End Function
