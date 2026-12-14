MACHINE MakeCounter(STEP)
CONSTRAINTS STEP : NAT1
OPERATIONS
  res <-- increment(n) =
  PRE n : INT
  THEN
    res := n + STEP
  END
END

MACHINE StepFiveCounter
INCLUDES StepFive.MakeCounter(5)
PROMOTES StepFive.increment
END
