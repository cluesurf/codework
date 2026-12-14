-- Lean manages heap values with deterministic automatic reference counting (ARC).
structure TrackedBuffer where
  label : String
  refs : IO.Ref Nat

def releaseBuffer (buf : TrackedBuffer) (log : IO.Ref (Array String)) : IO Unit := do
  let remaining ← buf.refs.modifyGet fun count => (count - 1, count - 1)
  if remaining == 0 then
    log.modify (·.push s!"deinit:{buf.label}")

def arcDemo : IO (Array String × Array String) := do
  let log ← IO.mkRef #[]
  let buf : TrackedBuffer := { label := "alpha", refs := ← IO.mkRef 2 }
  releaseBuffer buf log
  let afterFirst ← log.get
  releaseBuffer buf log
  let afterSecond ← log.get
  pure (afterFirst, afterSecond)
