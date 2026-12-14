---- MODULE Assertions ----
EXTENDS Integers, TLC

PositiveRatio(numerator, denominator) ==
    IF Assert(denominator > 0, "denominator must be positive")
    THEN numerator \div denominator
    ELSE 0
====
