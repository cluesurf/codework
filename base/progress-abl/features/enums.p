/* Native ENUM types restrict values to a closed set of named members */
ENUM TrafficLight:
    DEFINE ENUM Red Yellow Green.
END ENUM.

FUNCTION nextLight RETURNS TrafficLight (INPUT light AS TrafficLight):
    CASE light:
        WHEN TrafficLight:Red    THEN RETURN TrafficLight:Green.
        WHEN TrafficLight:Green  THEN RETURN TrafficLight:Yellow.
        WHEN TrafficLight:Yellow THEN RETURN TrafficLight:Red.
    END CASE.
END FUNCTION.

PUT UNFORMATTED nextLight(TrafficLight:Red):ToString() SKIP.    /* Green */
PUT UNFORMATTED nextLight(TrafficLight:Green):ToString() SKIP.  /* Yellow */
PUT UNFORMATTED nextLight(TrafficLight:Yellow):ToString() SKIP. /* Red */
