WITH 2.5 AS radius
WITH 3.141592653589793 * radius * radius AS circleArea,
     1.0 / 0.0 AS posInf,
     0.0 / 0.0 AS notANumber
RETURN circleArea,
       posInf,
       isNaN(notANumber) AS isIndeterminate,
       (notANumber <> notANumber) AS nanNotEqualSelf;
