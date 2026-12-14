-- Lake caches per-module `.olean` files and Lean's elaborator tracks snapshot dependencies.
-- Editing `ModuleB.compute` reuses cached `ModuleA` artifacts and recompiles only `ModuleB`.
namespace ModuleA
  def offset : Int := 10
end ModuleA

namespace ModuleB
  def compute (x : Int) : Int :=
    x + ModuleA.offset
end ModuleB

def main : IO Unit :=
  IO.println (ModuleB.compute 32)
