record Node (label : String) (next : Option Node)

def gcCycleDemo : String :=
  let tail := Node "tail" None
  let middle := Node "middle" (Some tail)
  let head := Node "head" (Some middle)
  let _ := cyclePair "orphanA" "orphanB"
  gc_collect ()
  head.label
