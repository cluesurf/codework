---- MODULE ConditionalExpressions ----
EXTENDS Integers

Tier(temp) ==
    IF temp >= 30 THEN "hot"
    ELSE IF temp >= 15 THEN "mild"
    ELSE "cold"
====
