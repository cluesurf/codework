WITH 2.5 AS radius, 3.14159 AS π
WITH π, radius * radius AS δ
WITH π * δ AS circleArea
RETURN circleArea;
