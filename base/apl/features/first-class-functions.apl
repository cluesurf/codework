⍝ Workaround: wrap operations in first-class namespaces stored in an array.
:Namespace AddOne
  Apply ← {⍵ + 1}
:EndNamespace

:Namespace Square
  Apply ← {⍵ × ⍵}
:EndNamespace

∇ acc ← ops ApplyAll initial ;op
  acc ← initial
  :For op :In ops
    acc ← op.Apply acc
  :EndFor
∇

result ← (AddOne Square) ApplyAll 3   ⍝ 16 (3 -> 4 -> 16)
