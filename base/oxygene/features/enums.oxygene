namespace EnumsDemo;

type
  TrafficLight = public enum(Red, Yellow, Green);

method NextLight(light: TrafficLight): TrafficLight;
begin
  case light of
    TrafficLight.Red: exit TrafficLight.Green;
    TrafficLight.Green: exit TrafficLight.Yellow;
    TrafficLight.Yellow: exit TrafficLight.Red;
  end;
end;

end.
