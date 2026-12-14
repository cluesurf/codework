---- MODULE MakeCounter ----
EXTENDS Integers
CONSTANT Step

Increment(n) == n + Step
====

---- MODULE CounterApp ----
StepFive == INSTANCE MakeCounter WITH Step <- 5

Result == StepFive!Increment(10)
====
