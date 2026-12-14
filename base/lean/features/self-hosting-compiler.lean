-- Lean 4's compiler (`src/Lean`) is written in Lean 4 itself and bootstrapped
-- across stages (`stage0` -> `stage1` -> `stage2` -> `stage3`) until stage2 and stage3 match.
def stageFixpoint (stage2Hash stage3Hash : String) : Bool :=
  stage2Hash == stage3Hash

def main : IO Unit :=
  IO.println (stageFixpoint "sha256:abc" "sha256:abc")
