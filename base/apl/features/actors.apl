⍝ Dyalog's standard isolate library wraps state inside message-passing actors.
:Class CounterActor
  :Field Private count ← 0

  ∇ Increment
    :Access Public
    count +← 1
  ∇

  ∇ n ← GetCount
    :Access Public
    n ← count
  ∇
:EndClass

actor ← ⎕SE.Dyalog.Isolate.New ⎕NEW CounterActor
actor.Increment
actor.Increment
total ← actor.GetCount   ⍝ 2
