MACHINE Traffic
SETS TrafficLight = { Red, Yellow, Green }
OPERATIONS
  next <-- nextLight(light) =
  PRE light : TrafficLight
  THEN
    CASE light OF
      EITHER Red THEN next := Green
      OR Green THEN next := Yellow
      OR Yellow THEN next := Red
      END
    END
  END
END
