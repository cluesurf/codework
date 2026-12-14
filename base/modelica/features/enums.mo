package TrafficDemo
  type TrafficLight = enumeration(Red, Yellow, Green);

  function nextLight
    input TrafficLight light;
    output TrafficLight next;
  algorithm
    if light == TrafficLight.Red then
      next := TrafficLight.Green;
    elseif light == TrafficLight.Green then
      next := TrafficLight.Yellow;
    else
      next := TrafficLight.Red;
    end if;
  end nextLight;
end TrafficDemo;
