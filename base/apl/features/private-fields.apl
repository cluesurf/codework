⍝ :Field Private restricts state access strictly to methods inside the class.
:Class SecretCounter
  :Field Private count ← 0

  ∇ value ← Next
    :Access Public
    count +← 1
    value ← count
  ∇
:EndClass

counter ← ⎕NEW SecretCounter
first ← counter.Next    ⍝ 1
second ← counter.Next   ⍝ 2
⍝ Reading counter.count from outside SecretCounter raises VALUE ERROR.
