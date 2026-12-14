-- Configure whole-program LTO in `lakefile.toml` with `moreLeancArgs = ["-flto"]`
-- so `MathUnit.doubleVal` inlines across translation units into `MainUnit`.
namespace MathUnit
  def doubleVal (x : Int) : Int :=
    x * 2
end MathUnit

def main : IO Unit :=
  IO.println (MathUnit.doubleVal 21)
