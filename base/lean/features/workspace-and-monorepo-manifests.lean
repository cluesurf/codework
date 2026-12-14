-- Workspace `lakefile.toml` coordinates both `math-lib` and `app-bin` under one `lake-manifest.json`:
--   [[lean_lib]] name = "MathLib"
--   [[lean_exe]] name = "app-bin" root = "AppBin"
namespace MathLib
  def add (a b : Int) : Int := a + b
end MathLib

def main : IO Unit :=
  IO.println (MathLib.add 2 3)
