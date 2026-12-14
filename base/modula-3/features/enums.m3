MODULE Enums;

TYPE
  TrafficLight = {Red, Yellow, Green};

PROCEDURE NextLight (light: TrafficLight): TrafficLight =
BEGIN
  CASE light OF
  | TrafficLight.Red => RETURN TrafficLight.Green;
  | TrafficLight.Green => RETURN TrafficLight.Yellow;
  | TrafficLight.Yellow => RETURN TrafficLight.Red;
  END;
END NextLight;

BEGIN
  EVAL NextLight (TrafficLight.Red);
  EVAL NextLight (TrafficLight.Green);
  EVAL NextLight (TrafficLight.Yellow);
END Enums.
